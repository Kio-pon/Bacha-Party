#include "Time.hpp"

#include <iomanip>
#include <iostream>
// Time(3661) -> 01:01:01

// Time(2, 40, 10)  -> 02:40:10
// Time(25, 10, 23) -> 01:10:23
Time::Time(const int seconds) {
    m_hours   = seconds / 3600;
    m_minutes = (seconds % 3600) / 60;
    m_seconds = seconds % 60;
    m_hours   = m_hours % 24;
}

// Time(2, 40, 10)  -> 02:40:10
// Time(25, 10, 23) -> 01:10:23
Time::Time(const int hours, const int minutes, const int seconds)
    : Time(hours * 3600 + minutes * 60 + seconds) {}
// Time(1, 20, 30) + 3045 -> Time(2, 11, 15)

Time Time::operator+(const Time& other) const {
    int totalSeconds =
        (m_hours * 3600 + m_minutes * 60 + m_seconds) +
        (other.m_hours * 3600 + other.m_minutes * 60 + other.m_seconds);
    return Time(totalSeconds);
}

Time Time::operator+(const int other) const {
    int totalSeconds = (m_hours * 3600 + m_minutes * 60 + m_seconds) + other;
    return Time(totalSeconds);
}

// Time(2, 10, 0) - Time(1, 50, 0) -> 00:20:00
Time Time::operator-(const Time& other) const {
    int totalSeconds =
        (m_hours * 3600 + m_minutes * 60 + m_seconds) -
        (other.m_hours * 3600 + other.m_minutes * 60 + other.m_seconds);
    return Time(totalSeconds);
}

// Time(1, 0, 0) - 90 -> 00:58:30
Time Time::operator-(const int other) const {
    int totalSeconds = (m_hours * 3600 + m_minutes * 60 + m_seconds) - other;
    return Time(totalSeconds);
}

// Time(1, 0, 0) == Time(1, 0, 0) -> true
// Time(1, 0, 0) == Time(0, 59, 59) -> false
bool Time::operator==(const Time& other) const {
    int diff = (m_hours * 3600 + m_minutes * 60 + m_seconds) -
               (other.m_hours * 3600 + other.m_minutes * 60 + other.m_seconds);
    return diff == 0;
}

// Time(1, 0, 0) == 3600 -> true
// Time(1, 0, 0) == 3599 -> false
bool Time::operator==(const int other) const {
    int diff = (m_hours * 3600 + m_minutes * 60 + m_seconds) - other;
    return diff == 0;
}

// Time(1, 0, 0) != Time(0, 59, 59) -> true
// Time(1, 0, 0) != Time(1, 0, 0) -> false
bool Time::operator!=(const Time& other) const {
    int diff = (m_hours * 3600 + m_minutes * 60 + m_seconds) -
               (other.m_hours * 3600 + other.m_minutes * 60 + other.m_seconds);
    return diff != 0;
}

// Time(1, 0, 0) != 3599 -> true
// Time(1, 0, 0) != 3600 -> false
bool Time::operator!=(const int other) const {
    int diff = (m_hours * 3600 + m_minutes * 60 + m_seconds) - other;
    return diff != 0;
}

// Time(1, 0, 0) < Time(2, 0, 0) -> true
// Time(1, 0, 0) < Time(0, 59, 59) -> false
bool Time::operator<(const Time& other) const {
    int diff = (m_hours * 3600 + m_minutes * 60 + m_seconds) -
               (other.m_hours * 3600 + other.m_minutes * 60 + other.m_seconds);
    return diff < 0;
}

// Time(1, 0, 0) < 7200 -> true
// Time(1, 0, 0) < 3599 -> false
bool Time::operator<(const int other) const {
    int diff = (m_hours * 3600 + m_minutes * 60 + m_seconds) - other;
    return diff < 0;
}

// Time(2, 0, 0) > Time(1, 0, 0) -> true
// Time(1, 0, 0) > Time(1, 0, 1) -> false
bool Time::operator>(const Time& other) const {
    int diff = (m_hours * 3600 + m_minutes * 60 + m_seconds) -
               (other.m_hours * 3600 + other.m_minutes * 60 + other.m_seconds);
    return diff > 0;
}

// Time(2, 0, 0) > 3600 -> true
// Time(1, 0, 0) > 3601 -> false
bool Time::operator>(const int other) const {
    int totalSeconds = m_hours * 3600 + m_minutes * 60 + m_seconds;
    return totalSeconds > other;
}

void Time::show() const {
    std::cout << std::setfill('0') << std::setw(2) << m_hours << ":"
              << std::setfill('0') << std::setw(2) << m_minutes << ":"
              << std::setfill('0') << std::setw(2) << m_seconds << std::endl;
}

int Time::getHours() const { return m_hours; }

int Time::getMinutes() const { return m_minutes; }

int Time::getSeconds() const { return m_seconds; }