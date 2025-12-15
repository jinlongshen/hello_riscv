#include <cstdlib>

namespace __gnu_cxx
{
void __verbose_terminate_handler()
{
    while (1)
        ;
}
} // namespace __gnu_cxx

int main(int argc, char** argv)
{
    char* p = static_cast<char*>(std::malloc(10));
    if (p)
    {
        p[0] = '\0';
        std::free(p);
    }

    return 0;
}
