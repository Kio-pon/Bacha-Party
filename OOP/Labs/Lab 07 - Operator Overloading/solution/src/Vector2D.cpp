#include "Vector2D.hpp"

/// @brief Stream output operator for `Vector2D`
/// @param os The output stream
/// @param v The vector to output
/// @return The output stream
std::ostream& operator<<(std::ostream& os, const Vector2D& v) {
    os << "Vector2D(" << v.m_x << ", " << v.m_y << ")";
    return os;
}



Vector2D::Vector2D(const double x, const double y) {
    // m_x = x;
    // m_y = y;
    Location.xloc = x;
    Location.yloc = y;
}

Vector2D Vector2D::operator+(const Vector2D& other) const {
    return Vector2D(m_x + other.m_x, m_y + other.m_y);
}

Vector2D Vector2D::operator-(const Vector2D& other) const {
    return Vector2D(m_x - other.m_x, m_y - other.m_y);
}

Vector2D Vector2D::operator*(const double scalar) const {
    return Vector2D(m_x * scalar, m_y * scalar);
}

// Bignum R1
// Bignum R2(R1.s,R2.a)
//  R2 = R1
// R2(R1)
Vector2D& Vector2D::operator+=(const Vector2D& other) {
    // m_x += other.m_x;
    // m_y += other.m_y;
    *this = *this + other;
    // x+=2
    // x = x + 2
    return ;
}

Vector2D& Vector2D::operator-=(const Vector2D& other) {
    m_x -= other.m_x;
    m_y -= other.m_y;
    return *this;
}

Vector2D& Vector2D::operator*=(const double scalar) {
    m_x *= scalar;
    m_y *= scalar;
    return *this;
}

double Vector2D::operator*(const Vector2D& other) const {
    return (m_x * other.m_x + m_y * other.m_y);
}

bool Vector2D::operator==(const Vector2D& other) const {
    return (m_x == other.m_x && m_y == other.m_y);
}

bool Vector2D::operator!=(const Vector2D& other) const {
    return !(*this == other);
}

double Vector2D::operator[](int index) const {
    if (index == 0) return Location.xloc;
    if (index == 1) return Location.yloc;
    return 0.0;  // or throw an exception for invalid index
}

//! Already implemented for you

V2D R1(2,3);
cout << R[2]