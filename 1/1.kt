fun trailingZeros(n: Int): Int {
    var count = 0
    var temp = n
    while (temp >= 5) {
        temp /= 5
        count += temp
    }
    return count
}

fun main() {
    val n = readLine()!!.toInt()
    println(trailingZeros(n))
}
