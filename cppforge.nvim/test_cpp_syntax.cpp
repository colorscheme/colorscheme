// Test C++ file to showcase cppforge colorscheme syntax highlighting
// This file demonstrates various C++ language features and syntax elements

#include <iostream>
#include <vector>
#include <memory>
#include <string_view>
#include <concepts>
#include <coroutine>

// TODO: Add more test cases
// FIXME: This is just for demonstration
// NOTE: Modern C++ features are highlighted

#define MAX_SIZE 1000
#define LOG(x) std::cout << x << std::endl

// Namespace and modern C++ features
namespace cppforge::demo {
    
    // C++20 Concepts
    template<typename T>
    concept Addable = requires(T a, T b) {
        a + b;
    };
    
    // Template class with C++11/14/17 features
    template<typename T>
    class Container {
    private:
        std::vector<T> data_;
        mutable std::mutex mutex_;
        
    public:
        // Constructor with initializer list (C++11)
        explicit Container(std::initializer_list<T> init) 
            : data_{init} {}
        
        // Move constructor (C++11)
        Container(Container&& other) noexcept 
            : data_{std::move(other.data_)} {}
        
        // Constexpr function (C++11/14)
        [[nodiscard]] constexpr size_t size() const noexcept {
            return data_.size();
        }
        
        // Auto return type deduction (C++14)
        auto begin() const -> decltype(data_.begin()) {
            return data_.begin();
        }
        
        // C++17 structured bindings and if constexpr
        template<typename U>
        auto process() const {
            if constexpr (std::is_arithmetic_v<U>) {
                auto [min, max] = std::minmax_element(data_.begin(), data_.end());
                return std::make_pair(*min, *max);
            } else {
                return data_.front();
            }
        }
        
        // C++20 requires clause
        template<Addable T2>
        auto add_all(const T2& value) requires std::same_as<T, T2> {
            std::transform(data_.begin(), data_.end(), data_.begin(),
                          [value](const auto& item) { return item + value; });
        }
    };
    
    // C++20 Coroutine example
    struct Task {
        struct promise_type {
            Task get_return_object() { return {}; }
            std::suspend_never initial_suspend() { return {}; }
            std::suspend_never final_suspend() noexcept { return {}; }
            void return_void() {}
            void unhandled_exception() {}
        };
    };
    
    Task example_coroutine() {
        co_await std::suspend_always{};
        co_return;
    }
    
    // Lambda expressions (C++11) with generic lambdas (C++14)
    auto lambda_demo = [](const auto& container) {
        return std::all_of(container.begin(), container.end(),
                          [](const auto& item) { return item > 0; });
    };
    
    // C++17 inline variables
    inline constexpr int MAGIC_NUMBER = 42;
    
    // Smart pointers and RAII
    class Resource {
    private:
        std::unique_ptr<int[]> buffer_;
        size_t size_;
        
    public:
        explicit Resource(size_t size) 
            : buffer_{std::make_unique<int[]>(size)}, size_{size} {}
        
        // Range-based for loop (C++11)
        void initialize() {
            for (auto i = 0u; i < size_; ++i) {
                buffer_[i] = static_cast<int>(i);
            }
        }
        
        // Operator overloading
        int& operator[](size_t index) noexcept {
            return buffer_[index];
        }
        
        const int& operator[](size_t index) const noexcept {
            return buffer_[index];
        }
    };
    
    // Exception handling
    class CustomException : public std::exception {
    public:
        const char* what() const noexcept override {
            return "Custom exception occurred";
        }
    };
    
    // Function with various C++ features
    [[maybe_unused]] void demonstrate_features() try {
        // C++11 features
        auto numbers = std::vector<int>{1, 2, 3, 4, 5};
        auto ptr = std::make_shared<Resource>(100);
        
        // C++14 features
        auto generic_lambda = [](auto x, auto y) { return x + y; };
        
        // C++17 features
        if (auto result = generic_lambda(10, 20); result > 25) {
            std::cout << "Result is greater than 25: " << result << '\n';
        }
        
        // C++20 features
        Container<int> container{1, 2, 3, 4, 5};
        if constexpr (std::is_same_v<int, int>) {
            container.add_all(10);
        }
        
        // Raw string literals (C++11)
        const char* raw_string = R"(
            This is a raw string literal
            with multiple lines and "quotes"
        )";
        
        // User-defined literals (C++11)
        using namespace std::string_literals;
        auto str = "Hello, World!"s;
        
        // Structured bindings (C++17)
        auto [min_val, max_val] = container.process<int>();
        
        throw CustomException{};
        
    } catch (const std::exception& e) {
        LOG("Exception caught: " << e.what());
    }
    
} // namespace cppforge::demo

// Main function
int main() {
    using namespace cppforge::demo;
    
    // Static assertions (C++11)
    static_assert(sizeof(int) >= 4, "int must be at least 4 bytes");
    
    // Type aliases (C++11)
    using StringContainer = Container<std::string>;
    
    // Initialization
    StringContainer names{"Alice", "Bob", "Charlie"};
    
    // Modern for loop with structured binding
    for (const auto& [index, name] : std::views::enumerate(names)) {
        std::cout << index << ": " << name << '\n';
    }
    
    demonstrate_features();
    
    return 0;
}