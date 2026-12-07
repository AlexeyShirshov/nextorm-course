using Microsoft.Data.Sqlite;

// Course fixture, not part of the Nextorm query demonstration.
internal static class DemoDatabase
{
    public static SqliteConnection Open()
    {
        var connection = new SqliteConnection("Data Source=:memory:");
        try
        {
            connection.Open();

            using var stream = typeof(DemoDatabase).Assembly
                .GetManifestResourceStream("NextormCourse.Quickstart.sql")
                ?? throw new InvalidOperationException("Missing course SQL fixture.");
            using var reader = new StreamReader(stream);
            using var command = connection.CreateCommand();
            command.CommandText = reader.ReadToEnd();
            command.ExecuteNonQuery();

            return connection;
        }
        catch
        {
            connection.Dispose();
            throw;
        }
    }
}
