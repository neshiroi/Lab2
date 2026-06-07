defmodule EvenLength do
  def count do
    n = IO.gets("") |> String.trim() |> String.to_integer()
    count_numbers(n, 0)
  end
  
  defp count_numbers(0, acc), do: IO.puts(acc)
  defp count_numbers(n, acc) do
    num = IO.gets("") |> String.trim()
    new_acc = if rem(String.length(num), 2) == 0, do: acc + 1, else: acc
    count_numbers(n - 1, new_acc)
  end
end

EvenLength.count()
