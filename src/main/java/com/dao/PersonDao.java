package com.dao;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.apache.ibatis.session.SqlSession;
import org.apache.ibatis.session.SqlSessionFactory;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import com.vo.Person;

public class PersonDao implements PersonDaoImpl {
	SqlSessionFactory sqlSessionFactory = null;

	final static Logger log = LogManager.getLogger(PersonDao.class);

	public PersonDao(SqlSessionFactory sqlSessionFactory) {
		this.sqlSessionFactory = sqlSessionFactory;
		
	}

	@Override
	public List<Person> selectAll()
	{
		List<Person> list = null;
		SqlSession session = sqlSessionFactory.openSession();
		
		HashMap<String, Object> params = new HashMap<String, Object>();
		
		params.put("column", "id");
		params.put("sort", "ASC");
		
		try {
			list = session.selectList("Person.selectAll", params);
		} finally {
			session.close();
		}
		
		//System.out.println("debug> selectAll() : " + list);
		
		return list;
	}
	
	@Override
	public List<Person> selectAllLimit(int offset, int recordsPerPage)
	{
		List<Person> list = null;
		SqlSession session = sqlSessionFactory.openSession();
		
		HashMap<String, Object> params = new HashMap<String, Object>();
		
		params.put("column", "id");
		params.put("sort", "ASC");
		params.put("offset", offset);
		params.put("recordsPerPage", recordsPerPage);		
		
		try {
			list = session.selectList("Person.selectAll", params);
		} finally {
			session.close();
		}
		
		//System.out.println("debug> selectAll() : " + list);
		
		return list;
	}
	
	@Override
	public Person selectById(int id) {
		Person person = null;
		SqlSession session = sqlSessionFactory.openSession();
		
		try {
			person = session.selectOne("Person.selectById", id);
		} finally {
			session.close();
		}
		
		return person;		
	}
	

	@Override
	public int selectCount() {
		SqlSession session = sqlSessionFactory.openSession();
		int			n;
		
		try {
			n = session.selectOne("Person.selectCount");
			
		} finally {
			session.close();
		}
		
		return n;
	}

	@Override
	public int insert(Person person) {
		int id = -1;
		
		SqlSession session = sqlSessionFactory.openSession();
		 
        try {
            id = session.insert("Person.insert", person);
        } finally {
            session.commit();
            session.close();
        }
        
        return id;
	}
	
	// 첫번째 방법
	@Override
	public int insertList(Map<String, Object> map) {
		int id = -1;
		SqlSession session = sqlSessionFactory.openSession();
		
		@SuppressWarnings("unchecked")
		List<Person> list = (ArrayList<Person>)map.get("personList");
		
		System.out.println("Debug> list : " + list);
		
		try {
			for (Person person : list)
				id = session.insert("Person.insert", person);
		} finally {
			session.commit();
			session.close();
		}
		
		return id;
	}

	// 두번째 방법
	@Override
	public int insertList2(Map<String, Object> map) {
		int id = -1;
		SqlSession session = sqlSessionFactory.openSession();
		
		try {
			id = session.insert("Person.insertMap", map);
		} finally {
			session.commit();
			session.close();
		}
		
		return id;
	}
	
	@Override
	public void update(Person person) {
		SqlSession session = sqlSessionFactory.openSession();
		 
        try {
        	session.update("Person.update", person);
        } finally {
            session.commit();
            session.close();
        }
	}
	
	@Override
	public int delete(int id) {
		SqlSession session = sqlSessionFactory.openSession();

		try {
			session.delete("Person.delete", id);
		} finally {
			session.commit();
			session.close();
		}

		return 1;
	}
}