package com.filter;

import java.io.IOException;

import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.FilterConfig;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;

/**
 * Servlet Filter implementation class ExampleBFilter
 */
public class HangulEncodingFilter implements Filter {

	/**
	 * 인코딩을 수행할 인코딩 캐릭터 셋 지정
	 */
	String encoding;

	/**
	 * 필터 설정 관리자
	 */
	FilterConfig filterConfig;

	/**
	 * Default constructor.
	 */
	public HangulEncodingFilter() {

	}

	/**
	 * @see Filter#init(FilterConfig)
	 */
	public void init(FilterConfig fConfig) throws ServletException {

		this.filterConfig = fConfig;
		this.encoding = fConfig.getInitParameter("charset");
	}

	/**
	 * @see Filter#destroy()
	 */
	public void destroy() {

		this.encoding = null;
		this.filterConfig = null;
	}

	/**
	 * @see Filter#doFilter(ServletRequest, ServletResponse, FilterChain)
	 */
	public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
			throws IOException, ServletException {

		// request.setCharacterEncoding("utf-8");

		if (request.getCharacterEncoding() == null) {
			if (encoding != null) {
				request.setCharacterEncoding(encoding);
			}
		}

		chain.doFilter(request, response);
	}
}