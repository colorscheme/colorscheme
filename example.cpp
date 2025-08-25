// CppNight Colorscheme Demo
// This file demonstrates C++ syntax highlighting with CppNight

#include <iostream>
#include <vector>
#include <memory>
#include <algorithm>
#include <concepts>

#define MAX_SIZE 100
#define DEBUG_MODE

namespace geometry {
    
    // Modern C++ concepts (C++20)
    template<typename T>
    concept Numeric = std::integral<T> || std::floating_point<T>;
    
    // Class definition with template
    template<Numeric T>
    class Point {
    private:
        T x_, y_;
        static constexpr T DEFAULT_VALUE = T{0};
        
    public:
        // Constructor with member initializer list
        Point(T x = DEFAULT_VALUE, T y = DEFAULT_VALUE) 
            : x_(x), y_(y) {}
        
        // Const member function
        [[nodiscard]] constexpr T distance_squared() const noexcept {
            return x_ * x_ + y_ * y_;
        }
        
        // Operator overloading
        Point operator+(const Point& other) const {
            return Point(x_ + other.x_, y_ + other.y_);
        }
        
        // Modern C++ features
        auto get_coordinates() const -> std::pair<T, T> {
            return std::make_pair(x_, y_);
        }
    };
    
    // Enum class (C++11)
    enum class Shape : int {
        CIRCLE = 1,
        RECTANGLE = 2,
        TRIANGLE = 3
    };
    
    // Coroutine example (C++20)
    auto fibonacci_generator() -> std::generator<int> {
        int a = 0, b = 1;
        while (true) {
            co_yield a;
            auto temp = a + b;
            a = b;
            b = temp;
        }
    }
    
} // namespace geometry

// Global function with template and requires clause
template<geometry::Numeric T>
requires std::is_arithmetic_v<T>
void process_points(const std::vector<geometry::Point<T>>& points) {
    // TODO: Implement point processing algorithm
    // FIXME: Handle edge case for empty vector
    // NOTE: Consider performance optimizations
    
    if (points.empty()) {
        std::cerr << "Warning: Empty point vector!\n";
        return;
    }
    
    // Range-based for loop (C++11)
    for (const auto& point : points) {
        auto [x, y] = point.get_coordinates(); // Structured binding (C++17)
        
        // Lambda expression (C++11)
        auto print_point = [&](const char* prefix) {
            std::cout << prefix << "(" << x << ", " << y << ")\n";
        };
        
        print_point("Point: ");
    }
    
    // Algorithm with lambda
    auto max_distance = std::max_element(points.begin(), points.end(),
        [](const auto& a, const auto& b) {
            return a.distance_squared() < b.distance_squared();
        });
        
    if (max_distance != points.end()) {
        std::cout << "Farthest point found!\n";
    }
}

// Smart pointer usage
std::unique_ptr<geometry::Point<double>> create_point(double x, double y) {
    return std::make_unique<geometry::Point<double>>(x, y);
}

// Main function
int main() {
    try {
        // Variable declarations
        constexpr int POINT_COUNT = 5;
        std::vector<geometry::Point<float>> points;
        points.reserve(POINT_COUNT);
        
        // Initialize points
        for (int i = 0; i < POINT_COUNT; ++i) {
            points.emplace_back(static_cast<float>(i), static_cast<float>(i * 2));
        }
        
        // Process points
        process_points(points);
        
        // Modern C++ features demonstration
        auto point_ptr = create_point(3.14, 2.71);
        if (point_ptr) {
            std::cout << "Created point at heap\n";
        }
        
        // Switch statement with enum class
        geometry::Shape current_shape = geometry::Shape::CIRCLE;
        switch (current_shape) {
            case geometry::Shape::CIRCLE:
                std::cout << "Processing circle\n";
                break;
            case geometry::Shape::RECTANGLE:
                std::cout << "Processing rectangle\n";
                break;
            case geometry::Shape::TRIANGLE:
                std::cout << "Processing triangle\n";
                break;
            default:
                std::cout << "Unknown shape\n";
        }
        
        return 0;
        
    } catch (const std::exception& e) {
        std::cerr << "Error: " << e.what() << '\n';
        return 1;
    }
}