// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// A small recursive-descent JSON reader, enough for ru_config.json. No external
// dependency so the daemon builds standalone on the board's toolchain.
#pragma once
#include <cstdint>
#include <map>
#include <memory>
#include <stdexcept>
#include <string>
#include <vector>

namespace nrru {

struct Json {
  enum class Type { null, boolean, number, string, array, object };
  Type type = Type::null;
  bool b = false;
  double num = 0;
  std::string str;
  std::vector<Json> arr;
  std::map<std::string, Json> obj;

  const Json& operator[](const std::string& k) const {
    auto it = obj.find(k);
    if (it == obj.end()) throw std::runtime_error("missing JSON key: " + k);
    return it->second;
  }
  bool has(const std::string& k) const { return obj.count(k) != 0; }
  long as_int() const { return static_cast<long>(num); }
  double as_num() const { return num; }
  const std::string& as_str() const { return str; }
  bool as_bool() const { return b; }
  std::vector<long> as_int_list() const {
    std::vector<long> v;
    for (const auto& e : arr) v.push_back(e.as_int());
    return v;
  }
};

class JsonParser {
 public:
  static Json parse(const std::string& text) {
    JsonParser p(text);
    p.ws();
    Json v = p.value();
    p.ws();
    if (p.i_ != p.s_.size()) throw std::runtime_error("trailing JSON");
    return v;
  }

 private:
  explicit JsonParser(const std::string& s) : s_(s) {}
  const std::string& s_;
  size_t i_ = 0;

  void ws() { while (i_ < s_.size() && (s_[i_] == ' ' || s_[i_] == '\n' ||
                                        s_[i_] == '\t' || s_[i_] == '\r')) ++i_; }
  char peek() { return i_ < s_.size() ? s_[i_] : '\0'; }
  char get() { return s_[i_++]; }
  void expect(char c) {
    if (peek() != c) throw std::runtime_error(std::string("expected '") + c + "'");
    ++i_;
  }

  Json value() {
    ws();
    switch (peek()) {
      case '{': return object();
      case '[': return array();
      case '"': { Json j; j.type = Json::Type::string; j.str = string(); return j; }
      case 't': case 'f': return boolean();
      case 'n': lit("null"); return Json{};
      default: return number();
    }
  }
  Json object() {
    Json j; j.type = Json::Type::object;
    expect('{'); ws();
    if (peek() == '}') { ++i_; return j; }
    while (true) {
      ws();
      std::string k = string();
      ws(); expect(':');
      j.obj[k] = value();
      ws();
      if (peek() == ',') { ++i_; continue; }
      expect('}'); break;
    }
    return j;
  }
  Json array() {
    Json j; j.type = Json::Type::array;
    expect('['); ws();
    if (peek() == ']') { ++i_; return j; }
    while (true) {
      j.arr.push_back(value());
      ws();
      if (peek() == ',') { ++i_; continue; }
      expect(']'); break;
    }
    return j;
  }
  std::string string() {
    expect('"');
    std::string out;
    while (peek() != '"') {
      char c = get();
      if (c == '\\') {
        char e = get();
        switch (e) {
          case 'n': out += '\n'; break; case 't': out += '\t'; break;
          case '"': out += '"'; break; case '\\': out += '\\'; break;
          case '/': out += '/'; break; default: out += e;
        }
      } else {
        out += c;
      }
    }
    expect('"');
    return out;
  }
  Json boolean() {
    Json j; j.type = Json::Type::boolean;
    if (peek() == 't') { lit("true"); j.b = true; } else { lit("false"); j.b = false; }
    return j;
  }
  Json number() {
    size_t start = i_;
    while (i_ < s_.size() && (std::isdigit((unsigned char)s_[i_]) || s_[i_] == '-' ||
                             s_[i_] == '+' || s_[i_] == '.' || s_[i_] == 'e' ||
                             s_[i_] == 'E')) ++i_;
    Json j; j.type = Json::Type::number;
    j.num = std::stod(s_.substr(start, i_ - start));
    return j;
  }
  void lit(const char* l) {
    for (; *l; ++l) if (get() != *l) throw std::runtime_error("bad literal");
  }
};

}  // namespace nrru
