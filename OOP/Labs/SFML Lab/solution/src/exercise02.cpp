#include <SFML/Graphics.hpp>
#include <iostream>

int main()
{
    sf::RenderWindow window(sf::VideoMode({300, 400}), "Stop Sign");
    window.setFramerateLimit(60);

    sf::CircleShape circle(80);
    circle.setFillColor(sf::Color::White);
    circle.setOutlineThickness(20);
    circle.setOutlineColor(sf::Color::Red);
    circle.setPosition({70, 50});

    sf::RectangleShape post(sf::Vector2f(30, 200));
    post.setFillColor(sf::Color::Black);
    post.setPosition({135, 200});

    sf::Font font;
    font.openFromFile("C:/Windows/Fonts/arial.ttf");
    sf::Text text(font);
    text.setString("STOP");
    text.setCharacterSize(50);
    text.setFillColor(sf::Color::Black);

    sf::FloatRect textBounds = text.getLocalBounds();
    text.setOrigin({textBounds.position.x + textBounds.size.x / 2.0f,
                    textBounds.position.y + textBounds.size.y / 2.0f});
    text.setPosition({300 / 2.0f, 130.0f});

    while (window.isOpen())
    {
        while (auto event = window.pollEvent())
        {
            if (event->is<sf::Event::Closed>())
                window.close();
        }

        window.clear(sf::Color::Cyan);
        window.draw(post);
        window.draw(circle);
        window.draw(text);
        window.display();
    }

    return 0;
}