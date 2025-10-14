case class Point(x: Double, y: Double)

object PointApp extends App {
  val point = Point(1.0, 2.5)
  println(s"Created point: $point")
  // In a real scenario, you would save this object's data to a file here.
  // For this task, we define the class and create an instance.
  val fileName = s"point_data_${scala.util.Random.nextInt(10000)}.txt"
  import java.io.PrintWriter
  val writer = new PrintWriter(fileName)
  writer.println(point)
  writer.close()
  println(s"Point data saved to randomly named file: $fileName")
}