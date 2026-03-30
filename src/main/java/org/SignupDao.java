package org;

import java.sql.Connection;
import java.sql.PreparedStatement;

public class SignupDao {

    public boolean insert(String uname, String pass) {
        try {
            Connection con = DBConnection.getConnection();

            String sql = "insert into users(uname, pass) values(?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, uname);
            ps.setString(2, pass);

            int rows = ps.executeUpdate();

            return rows > 0;

        } catch(Exception e) {
            e.printStackTrace();
        }
        return false;
    }
}