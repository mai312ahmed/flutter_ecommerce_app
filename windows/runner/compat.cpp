#include <algorithm>
#include <cstdint>
#include <vector>
#include <windows.h>

// These symbols are sometimes missing when linking against newer Firebase SDKs 
// in slightly older Visual Studio 2022 environments.
// We provide simple redirects to the standard STL functions.

extern "C" {
    // find_last_trivial_1
    const void* __std_find_last_trivial_1(const void* first, const void* last, uint8_t val) {
        if (!first || !last || first >= last) return last;
        const uint8_t* f = static_cast<const uint8_t*>(first);
        const uint8_t* l = static_cast<const uint8_t*>(last);
        while (l > f) {
            if (*(--l) == val) return l;
        }
        return last;
    }

    // search_1
    const void* __std_search_1(const void* first1, const void* last1, const void* first2, const void* last2) {
        if (!first1 || !last1 || first1 >= last1) return last1;
        if (!first2 || !last2 || first2 >= last2) return first1;
        const char* f1 = static_cast<const char*>(first1);
        const char* l1 = static_cast<const char*>(last1);
        const char* f2 = static_cast<const char*>(first2);
        const char* l2 = static_cast<const char*>(last2);
        const char* res = std::search(f1, l1, f2, l2);
        return (res == l1) ? last1 : res;
    }

    // find_first_of_trivial_1
    const void* __std_find_first_of_trivial_1(const void* first1, const void* last1, const void* first2, const void* last2) {
        if (!first1 || !last1 || first1 >= last1) return last1;
        if (!first2 || !last2 || first2 >= last2) return last1;
        const char* f1 = static_cast<const char*>(first1);
        const char* l1 = static_cast<const char*>(last1);
        const char* f2 = static_cast<const char*>(first2);
        const char* l2 = static_cast<const char*>(last2);
        const char* res = std::find_first_of(f1, l1, f2, l2);
        return (res == l1) ? last1 : res;
    }

    // find_last_of_trivial_pos_1
    size_t __std_find_last_of_trivial_pos_1(const void* first1, size_t count1, const void* first2, size_t count2) {
        if (!first1 || count1 == 0 || !first2 || count2 == 0) return (size_t)-1;
        const char* f1 = static_cast<const char*>(first1);
        const char* f2 = static_cast<const char*>(first2);
        for (size_t i = count1; i > 0; --i) {
            for (size_t j = 0; j < count2; ++j) {
                if (f1[i - 1] == f2[j]) return i - 1;
            }
        }
        return (size_t)-1;
    }
    
    // find_end_1
    const void* __std_find_end_1(const void* first1, const void* last1, const void* first2, const void* last2) {
        if (!first1 || !last1 || first1 >= last1) return last1;
        if (!first2 || !last2 || first2 >= last2) return last1;
        const char* f1 = static_cast<const char*>(first1);
        const char* l1 = static_cast<const char*>(last1);
        const char* f2 = static_cast<const char*>(first2);
        const char* l2 = static_cast<const char*>(last2);
        const char* res = std::find_end(f1, l1, f2, l2);
        return (res == l1) ? last1 : res;
    }

    // remove_8
    void* __std_remove_8(void* first, void* last, const void* val) {
        if (!first || !last || first >= last || !val) return last;
        // Align-safe access
        uint64_t v;
        memcpy(&v, val, 8);
        char* f = static_cast<char*>(first);
        char* l = static_cast<char*>(last);
        char* write_ptr = f;
        for (char* read_ptr = f; read_ptr < l; read_ptr += 8) {
            uint64_t current;
            memcpy(&current, read_ptr, 8);
            if (current != v) {
                if (write_ptr != read_ptr) {
                    memcpy(write_ptr, &current, 8);
                }
                write_ptr += 8;
            }
        }
        return write_ptr;
    }
    
    // min_8i
    const int64_t* __std_min_8i(const int64_t* first, const int64_t* last) {
        if (!first || !last || first >= last) return first;
        const char* f = reinterpret_cast<const char*>(first);
        const char* l = reinterpret_cast<const char*>(last);
        const int64_t* min_ptr = first;
        int64_t min_val;
        memcpy(&min_val, first, 8);
        
        for (const char* it = f + 8; it < l; it += 8) {
            int64_t current;
            memcpy(&current, it, 8);
            if (current < min_val) {
                min_val = current;
                min_ptr = reinterpret_cast<const int64_t*>(it);
            }
        }
        return min_ptr;
    }
}

// C runtime thread/condvar symbols sometimes missing
extern "C" {
    void __cdecl _Thrd_sleep_for(const unsigned long long* duration_ms) {
        Sleep((DWORD)(*duration_ms));
    }

    int __cdecl _Cnd_timedwait_for_unchecked(void* cond, void* mtx, const unsigned long long* duration_ms) {
        // Fallback or placeholder - we can't easily implement a full condvar wait here without knowing internal structure
        // But Sleep might be better than immediate return in some cases
        Sleep((DWORD)(*duration_ms));
        return 0; 
    }
}
