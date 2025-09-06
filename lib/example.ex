defmodule Example do
  use Application

  @impl true
  def start(_type, _args) do
    Example.main()
    opts = [strategy: :one_for_one]
    Supervisor.start_link([], opts)
  end

  @spec main() :: :ok
  # def main do
  #   name = "Samuel"
  #   # status = Enum.random([:gold, :silver, :bronze, :"not a member"])
  #   status = IO.gets("Enter membership status (gold, silver, bronze, not a member): ")
  #            |> String.trim()
  #            |> String.to_atom()

  #   case status do
  #     :gold -> IO.puts("Welcome back to the gold team, esteemed #{name}!")
  #     :silver -> IO.puts("Welcome back to the silver team, valued #{name}.")
  #     :bronze -> IO.puts("Welcome back to the bronze team, #{name}.")
  #     :"not a member" -> IO.puts("Welcome, #{name}. Please sign up for a membership.")
  #     _ -> IO.puts("Welcome, #{name}. Please sign up for a membership.")
  #   end
  # end

  def main do
    memberships = {:gold, :silver, :bronze}
    memberships = Tuple.insert_at(memberships, 3, :"not a member")
    # IO.inspect(memberships)

    prices = {100, 50, 25, 0}
    avg = div(Tuple.sum(prices), tuple_size(prices))

    IO.puts(
      "Average membership price for #{elem(memberships, 0)}, #{elem(memberships, 1)}, #{elem(memberships, 2)}, #{elem(memberships, 3)}: $#{avg}"
    )

    users = [
      {"Samuel", :gold},
      {"Tina", :silver},
      {"Linda", :bronze},
      {"Mark", :"not-a-member"}
    ]

    # for loop
    Enum.each(users, fn {name, membership} ->
      IO.puts("#{name} has a #{membership} membership.")
    end)

    # IO.puts("User #{elem(user, 0)} has a #{elem(user, 1)} membership.")
    # OR
    # {name, membership} = user # pattern matching ~ Destructuring
    # IO.puts("User #{name} has a #{membership} membership.")
  end
end
