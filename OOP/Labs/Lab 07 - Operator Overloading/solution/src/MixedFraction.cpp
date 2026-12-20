#include "MixedFraction.hpp"

/// @brief Computes the greatest common divisor of two integers.
/// @param a first integer
/// @param b second integer
/// @return The greatest common divisor of a and b.
int gcd(const int a, const int b) {
    if (b == 0) {
        return a;
    }
    return gcd(b, a % b);
}

/// @brief Stream output operator for `MixedFraction`
/// @param os The output stream
/// @param mf The mixed fraction to output
/// @return The output stream
std::ostream& operator<<(std::ostream& os, const MixedFraction& mf) {
    os << "MixedFraction(" << mf.m_whole << " " << mf.m_numerator << "/"
       << mf.m_denominator << ")";
    return os;
}

MixedFraction::MixedFraction(const int whole, const int numerator,
                             const int denominator) {
    m_denominator = denominator;
    m_numerator   = numerator % denominator;
    m_whole       = whole + numerator / denominator;
    normalize();
}

int MixedFraction::getWhole() const { return m_whole; }

int MixedFraction::getNumerator() const { return m_numerator; }

int MixedFraction::getDenominator() const { return m_denominator; }

void MixedFraction::normalize() {
    int common_divisor = gcd(m_numerator, m_denominator);
    m_numerator /= common_divisor;
    m_denominator /= common_divisor;
}

MixedFraction MixedFraction::operator+(const MixedFraction& other) const {
    int setnum =
        m_numerator * other.m_denominator + m_denominator * other.m_numerator;
    int setde = m_denominator * other.m_denominator;
    return MixedFraction(m_whole + other.m_whole, setnum, setde);
}

MixedFraction MixedFraction::operator-(const MixedFraction& other) const {
    return *this + MixedFraction(-other.m_whole, -other.m_numerator,
                                 other.m_denominator);
}

MixedFraction MixedFraction::operator*(const MixedFraction& other) const {
    int result_num = (m_whole * m_denominator + m_numerator) *
                     (other.m_whole * other.m_denominator + other.m_numerator);
    int result_den = m_denominator * other.m_denominator;
    return MixedFraction(0, result_num, result_den);
}

MixedFraction MixedFraction::operator/(const MixedFraction& other) const {
    int num2 = other.m_whole * other.m_denominator + other.m_numerator;
    int den2 = other.m_denominator;

    return *this * MixedFraction(0, den2, num2);
}

MixedFraction& MixedFraction::operator+=(const MixedFraction& other) {
    *this = *this + other;
    return *this;
}

MixedFraction& MixedFraction::operator-=(const MixedFraction& other) {
    *this = *this - other;
    return *this;
}

MixedFraction& MixedFraction::operator*=(const MixedFraction& other) {
    *this = *this * other;
    return *this;
}

MixedFraction& MixedFraction::operator/=(const MixedFraction& other) {
    *this = *this / other;
    return *this;
}

bool MixedFraction::operator==(const MixedFraction& other) const {
    int thisNum  = m_whole * m_denominator + m_numerator;
    int thisDen  = m_denominator;
    int otherNum = other.m_whole * other.m_denominator + other.m_numerator;
    int otherDen = other.m_denominator;
    return thisNum * otherDen == otherNum * thisDen;
}

bool MixedFraction::operator!=(const MixedFraction& other) const {
    return !(*this == other);
}