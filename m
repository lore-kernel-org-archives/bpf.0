Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.241
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797404783;
	b=oZJmBIM1nt5PBmN2sWppeU4JBXoCrlOBugosb3+V1MH1fKidxVOF7C6Oz22zrQI2/i+I
	 ChmSJgVxw8h/m67OoBI3YC4jLwmK3DobFSsS0a44HxQHfiyanNgNMY+mMThouxjzWGIwB
	 WxgK7B909jgLJtwlT9tJiQQIF503BHoZqeysvHPMxe2RVdZNRhTzRah9TnkIHrTGR0F/O
	 C/o5ZAPnBwhClpZr1fXCC2vDy1aowmrTTBeWWRDa3LCly4dAA7+u+SA8pNsm8CnUt8qIj
	 1swZJlNO/P7qFeNm2YqIJJCZBX8PP0bavPkmcQxmeAZ6BvYX7RN2zgZ3EdOubPfF+rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797404783;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=uw7y7sJQcThm8aX3aq8jpBF0qnXRuIjMiY7qbSFiK3k=;
	b=RxyB8pQYzqSJrEciAvCR+ay+mi50R9CTrjjB9zqH2iW68O0JkzzE0vzyNRVhojsG8+FT
	 uasEMewD50OP7H8ZfPe9fyhn6DQFrEHOxSt6HJlw9WSYNXi/pxMc3UYrSvrfJRrNGR9qO
	 ggjgrorZDqWKnXHfg/q0aZtqWLEEjECQoSbdHX2rqe9ljhOtgJCgcoI/zC+MCroPKRW6h
	 CusSR1pahlWwjqLFqlnEbZgoSQiUaajgVFn7t40Dq1lMusXEsIGjlS4p/odO/8IBfEE3k
	 9ysBpQTsVL04yltt+yukKSy9FeLMTfCnHzT4l1B6WP6iBHpsutuc7cQh8SN5CoHYuJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gwaOPM4P;
	arc=none smtp.remote-ip=91.218.175.241
Received: from mta0.migadu.com (out-241.mta0.migadu.com [91.218.175.241])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ECAF606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 07:06:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ECAF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gwaOPM4P
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=MhkafTKAmxW9Ulgj2PZVeXWmuRK5lv8KnYCuQifhNrg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797404779; v=1; x=1798009579;
 b=gwaOPM4Pls881RlKy5IvKWF02iY6bXmud+RaTnFg7WnuWofc7+8eYbPJ727CTVuthVV1KLAR
 5gyK10sI3yLa2QSDy6NPydy8SbzL6SUTCpO8wIxcBTJfMhhsgjNvrSI1DC8iOHnsYA+wvDWz0Bv
 Ty3A2iG3LoU0WIAtOnuoq6kQ=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4c6f130a07eb70ad;
	Wed, 16 Dec 2026 07:06:19 +0000
X-Mizu-Trace-ID: 4c6f130a07eb70ad
X-Migadu-Flow: FLOW_OUT
Message-ID: <361493ac-39c6-4137-92e2-aa36a8057226@linux.dev>
Date: Wed, 16 Dec 2026 15:06:06 +0800
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 bpf 3/3] selftest: bpf: Parse 3WHS ACK for Passive TFO.
To: Kuniyuki Iwashima <kuniyu@google.com>, Alexei Starovoitov
 <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>,
 "David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Martin KaFai Lau <martin.lau@linux.dev>, Amery Hung <ameryhung@gmail.com>,
 Simon Horman <horms@kernel.org>, Kuniyuki Iwashima <kuni1840@gmail.com>,
 bpf@vger.kernel.org, netdev@vger.kernel.org
References: <20261216054342.1697307-1-kuniyu@google.com>
 <20261216054342.1697307-4-kuniyu@google.com>
From: Jiayuan Chen <jiayuan.chen@linux.dev>
In-Reply-To: <20261216054342.1697307-4-kuniyu@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/16/26 1:43 PM, Kuniyuki Iwashima wrote:
> Currently, no test covers the scenario that preceding commits fixed.
> 
> Let's add a test case in bpf_tcp_ops_hdr.c to see if 3WHS ACK for
> Passive TFO can be parsed.
> 
> We could add the same test case for legacy SOCK_OPS later if really
> needed.
> 
> Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
> ---
>  .../bpf/prog_tests/bpf_tcp_ops_hdr.c          | 92 ++++++++++++++++++-
>  1 file changed, 91 insertions(+), 1 deletion(-)
> 
> diff --git a/tools/testing/selftests/bpf/prog_tests/bpf_tcp_ops_hdr.c b/tools/testing/selftests/bpf/prog_tests/bpf_tcp_ops_hdr.c
> index 244605e69e40..4f7302422f4f 100644
> --- a/tools/testing/selftests/bpf/prog_tests/bpf_tcp_ops_hdr.c
> +++ b/tools/testing/selftests/bpf/prog_tests/bpf_tcp_ops_hdr.c
> @@ -71,7 +71,97 @@ static void run_hdr_opt(void)
>  	close(cgroup_fd);
>  }
>  
> +static int wait_for_estab(int fd)
> +{
> +	struct tcp_info info;
> +	socklen_t len;
> +	int i;
> +
> +	for (i = 0; i < 100; i++) {
> +		len = sizeof(info);
> +		if (getsockopt(fd, SOL_TCP, TCP_INFO, &info, &len))
> +			return -1;
> +		if (info.tcpi_state == TCP_ESTABLISHED)
> +			return 0;
> +		usleep(1000);


Please use a busy loop with usleep; the framework has its own watchdog.

Nowadays, the host running BPF CI is under high load, and we have observed many
connect timeouts even when the timeout is set to 1s. This is especially true for s390x,
which is just an emulator.

> +	}
> +
> +	return -1;
> +}
> +
> +static void run_hdr_opt_tfo(void)
> +{
> +	int cgroup_fd, lfd = -1, fd = -1, afd = -1;
> +	struct bpf_tcp_ops_hdr *skel = NULL;
> +	static const char data[] = "TFO";
> +	struct bpf_link *link = NULL;
> +	struct netns_obj *ns = NULL;
> +	char buf[sizeof(data)] = {};
> +
> +	cgroup_fd = test__join_cgroup(CGROUP_PATH);
> +	if (!ASSERT_GE(cgroup_fd, 0, "join_cgroup"))
> +		return;
> +
> +	ns = netns_new(TEST_NETNS, true);
> +	if (!ASSERT_OK_PTR(ns, "netns_new"))
> +		goto done;
> +
> +	if (!ASSERT_OK(write_sysctl("/proc/sys/net/ipv4/tcp_fastopen", "1543"),
> +		       "write_sysctl"))
> +		goto done;
> +
> +	skel = bpf_tcp_ops_hdr__open_and_load();
> +	if (!ASSERT_OK_PTR(skel, "open_and_load"))
> +		goto done;
> +
> +	link = bpf_map__attach_cgroup_opts(skel->maps.test_hdr_ops, cgroup_fd, NULL);
> +	if (!ASSERT_OK_PTR(link, "attach_cgroup"))
> +		goto done;
> +
> +	lfd = start_server(AF_INET6, SOCK_STREAM, "::1", 0, 0);
> +	if (!ASSERT_GE(lfd, 0, "start_server"))
> +		goto done;
> +
> +	fd = fastopen_connect(lfd, data, sizeof(data), 0);
> +	if (!ASSERT_OK_FD(fd, "fastopen_connect"))
> +		goto done;
> +
> +	afd = accept(lfd, NULL, NULL);
> +	if (!ASSERT_OK_FD(afd, "accept"))
> +		goto done;
> +
> +	if (!ASSERT_EQ(recv(afd, buf, sizeof(buf), 0), sizeof(data), "recv"))
> +		goto done;
> +
> +	if (!ASSERT_EQ(memcmp(buf, data, sizeof(data)), 0, "recv data"))
> +		goto done;
> +
> +	if (!ASSERT_OK(wait_for_estab(afd), "wait_for_estab"))
> +		goto done;
> +
> +	/* Parse hook ran on the 3WHS ACK in passive TFO and recovered our option. */
> +	ASSERT_GT(skel->bss->parse_cnt, 0, "parse_cnt");
> +	ASSERT_GT(skel->bss->found_cnt, 0, "found_cnt");
> +	ASSERT_EQ(skel->bss->found_d0, TEST_OPT_D0, "found_d0");
> +	ASSERT_EQ(skel->bss->found_d1, TEST_OPT_D1, "found_d1");
> +
> +done:
> +	if (afd >= 0)
> +		close(afd);
> +	if (fd >= 0)
> +		close(fd);
> +	if (lfd >= 0)
> +		close(lfd);
> +	bpf_link__destroy(link);
> +	bpf_tcp_ops_hdr__destroy(skel);
> +	netns_free(ns);
> +	close(cgroup_fd);
> +}
> +
>  void test_bpf_tcp_ops_hdr(void)
>  {
> -	run_hdr_opt();
> +	if (test__start_subtest("hdr_opt"))
> +		run_hdr_opt();
> +	if (test__start_subtest("hdr_opt_tfo"))
> +		run_hdr_opt_tfo();
>  }

