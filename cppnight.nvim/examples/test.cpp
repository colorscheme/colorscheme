// examples/test.cpp
// Test file to showcase cppnight.nvim colorscheme features

#include <iostream>
#include <vector>
#include <memory>
#include <string>
#include <algorithm>
#include <concepts>

#define MAX_SIZE 1000
#define DEPRECATED [[deprecated("Use new_function instead")]]

// Modern C++20 concept
template<typename T>
concept Printable = requires(T t) {
    std::cout << t;
};

// Namespace demonstration
namespace cppnight {
    namespace utils {
        
        // Class with modern C++ features
        class DataProcessor {
        private:
            std::vector<int> data_;
            mutable std::mutex mutex_;
            static inline int instance_count_ = 0;
            
        public:
            // Constructor with member initializer list
            explicit DataProcessor(std::vector<int> data) 
                : data_(std::move(data)) {
                ++instance_count_;
            }
            
            // Destructor
            ~DataProcessor() {
                --instance_count_;
            }
            
            // Deleted copy constructor (C++11)
            DataProcessor(const DataProcessor&) = delete;
            DataProcessor& operator=(const DataProcessor&) = delete;
            
            // Move constructor (C++11)
            DataProcessor(DataProcessor&&) noexcept = default;
            DataProcessor& operator=(DataProcessor&&) noexcept = default;
            
            // Template method with auto return type (C++14)
            template<typename Func>
            auto process(Func&& func) const -> decltype(func(data_[0])) {
                std::lock_guard<std::mutex> lock(mutex_);
                return func(data_[0]);
            }
            
            // Constexpr function (C++11)
            constexpr static int max_size() noexcept {
                return MAX_SIZE;
            }
            
            // Range-based for loop compatible
            auto begin() const { return data_.begin(); }
            auto end() const { return data_.end(); }
            
            // C++20 spaceship operator
            auto operator<=>(const DataProcessor& other) const = default;
        };
        
        // Function template with concepts (C++20)
        template<Printable T>
        void print_value(const T& value) {
            std::cout << "Value: " << value << std::endl;
        }
        
        // Coroutine example (C++20)
        #include <coroutine>
        
        struct Task {
            struct promise_type {
                Task get_return_object() { return {}; }
                std::suspend_never initial_suspend() { return {}; }
                std::suspend_never final_suspend() noexcept { return {}; }
                void return_void() {}
                void unhandled_exception() {}
            };
        };
        
        Task async_process(const std::vector<int>& data) {
            for (const auto& item : data) {
                co_await std::suspend_always{};
                std::cout << "Processing: " << item << std::endl;
            }
            co_return;
        }
        
    } // namespace utils
} // namespace cppnight

// Global function with various C++ features
int main() {
    using namespace cppnight::utils;
    
    // Modern initialization (C++11)
    std::vector<int> data{1, 2, 3, 4, 5};
    
    // Smart pointer (C++11)
    auto processor = std::make_unique<DataProcessor>(data);
    
    // Lambda expression (C++11)
    auto lambda = [&](int value) mutable noexcept -> int {
        return value * 2;
    };
    
    // Range-based for loop (C++11)
    for (const auto& item : *processor) {
        print_value(item);
    }
    
    // Auto type deduction (C++11)
    auto result = processor->process(lambda);
    
    // Structured binding (C++17)
    auto [min, max] = std::minmax_element(data.begin(), data.end());
    
    // If with initializer (C++17)
    if (auto size = data.size(); size > 0) {
        std::cout << "Data size: " << size << std::endl;
    }
    
    // constexpr if (C++17)
    if constexpr (std::is_integral_v<decltype(result)>) {
        std::cout << "Result is integral: " << result << std::endl;
    }
    
    // TODO: Add more features
    // FIXME: Handle edge cases
    // NOTE: This is a test file
    // HACK: Temporary workaround
    // WARNING: Deprecated function usage
    
    return 0;
}

// Template specialization
template<>
void cppnight::utils::print_value<std::string>(const std::string& value) {
    std::cout << "String value: \"" << value << "\"" << std::endl;
}

// Function with various storage classes
static inline void utility_function() noexcept {
    thread_local int counter = 0;
    volatile bool flag = true;
    register int fast_var = 42;
    
    // C-style cast (avoid in modern C++)
    int* ptr = (int*)&counter;
    
    // Modern C++ casts
    auto const_ptr = const_cast<const int*>(ptr);
    auto static_ptr = static_cast<void*>(ptr);
    auto reinter_ptr = reinterpret_cast<char*>(ptr);
    
    // Exception handling
    try {
        if (!flag) {
            throw std::runtime_error("Error occurred");
        }
    } catch (const std::exception& e) {
        std::cerr << "Exception: " << e.what() << std::endl;
    } catch (...) {
        std::cerr << "Unknown exception" << std::endl;
    }
}

// Attributes and deprecation
DEPRECATED
void old_function() {
    // This function is deprecated
}

[[nodiscard]] int important_calculation() {
    return 42;
}

[[maybe_unused]] void possibly_unused_function() {
    // Might not be used
}