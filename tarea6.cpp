#include <iostream>
#include <string>
using namespace std;

int main()
{
	string palabra1, palabra2;
	int iguales = 0;

	cout << "Ingresa la primera palabra: ";
	cin >> palabra1;
	cout << "Ingresa la segunda palabra: ";
	cin >> palabra2;

	if (palabra1.length() != palabra2.length())
	{
		cout << "Las palabras tienen diferente tamano." << endl;
	}
	else
	{
		for (int i = 0; i < palabra1.length(); i++)
		{
			if (palabra1[i] == palabra2[i])
			{
				cout << "Posicion " << i + 1 << ": " << palabra1[i] << " y " << palabra2[i] << " son iguales" << endl;
				iguales++;
			}
			else
			{
				cout << "Posicion " << i + 1 << ": " << palabra1[i] << " y " << palabra2[i] << " son diferentes" << endl;
			}
		}

		cout << "Letras iguales: " << iguales << endl;
	}

	return 0;
}