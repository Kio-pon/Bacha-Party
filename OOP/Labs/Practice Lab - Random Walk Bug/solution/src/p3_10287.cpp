// P9.13 - Country class implementation

#include <iostream>
#include <string>
using namespace std;

class Country
{
private:
    string name;
    long long population;
    double area;

public:
    Country(string n, long long pop, double a)
    {
        name = n;
        population = pop;
        area = a;
    }

    string getName() const { return name; }

    long long getPopulation() const { return population; }

    double getArea() const { return area; }

    double getPopulationDensity() const { return population / area; }
};

int main()
{
    int numCountries = 6;
    Country countries[] = {
        Country("China", 1410000000, 9596961),
        Country("Nigeria", 230000000, 923768),
        Country("Germany", 84000000, 357022),
        Country("United States", 341000000, 9833520),
        Country("Brazil", 218000000, 8515767),
        Country("Australia", 27000000, 7692024)};

    int largestAreaIndex = 0;
    for (int i = 1; i < numCountries; i++)
    {
        if (countries[i].getArea() > countries[largestAreaIndex].getArea())
            largestAreaIndex = i;
    }

    int largestPopIndex = 0;
    for (int i = 1; i < numCountries; i++)
    {
        if (countries[i].getPopulation() > countries[largestPopIndex].getPopulation())
            largestPopIndex = i;
    }

    int largestDensityIndex = 0;
    for (int i = 1; i < numCountries; i++)
    {
        if (countries[i].getPopulationDensity() > countries[largestDensityIndex].getPopulationDensity())
            largestDensityIndex = i;
    }

    cout << "Country with the largest area:"
         << " " << countries[largestAreaIndex].getName() << endl
         << "Area: " << countries[largestAreaIndex].getArea() << " sq km" << endl
         << endl;

    cout << "Country with the largest population:"
         << " " << countries[largestPopIndex].getName() << endl
         << "Population: " << countries[largestPopIndex].getPopulation() << endl
         << endl;

    cout << "Country with the largest population density:"
         << " " << countries[largestDensityIndex].getName() << endl
         << "Density: " << countries[largestDensityIndex].getPopulationDensity() << " people per sq km" << endl
         << endl;

    return 0;
}
