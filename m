Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796962307;
	b=fpUmelT+0SEpGw4TfgyLsQMh7I7NH3rtq6kpdJzQ47tM9JvA911L3VqNQY9SDOhdmMfE
	 4iO5TCxT1G0FrD0ckpYX5jSIzt4QlTGXaaGnzvvQjSma2oO53kndtOrmoK1WUV5sZl7NJ
	 /TMZtravoeQJboWIrhAEwsiztBJOIAJWdXHI6KK0nUb6w756BTb8B9i5/AnqdMyxVh9s2
	 sYIG0KYx4NaEH9zTD9kd+m30W9dySK87Xhjnyuow+VgBQlP6lSdtOMXt9O0zNlG3u5uJx
	 sqZAro5Igly3wlRVBx4hezp33hUTq0AfHEyL2mwHE97RevAnFBUSk1wgpfFE1TKoJ1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962307;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=uf7snmMTe477x24Vvdi02sDJevlLf9pseMSKtfD3jTw=;
	b=v+UmRbuR2RFUHdRsTuZJuPF7yQdYzjILUGyFm2KavzMicuwPjo/6XZ1yk10Cx50O731f
	 rjeMKFFNzi89DG7CHN32Igu6DJfS94o0rll5vFVe4fnuadQZj9TJOT9xCIjJ1v0Gm36CD
	 kpjz/UWkACA9Qw0/QadXFQrH/FLOBZ4n5c97g1RMzduA2WUEwD/onWnQriM8Fm7dLEanL
	 zlfViLBEzjLjVDDPZzyLTtQ3QaAW3Tc4lEV7z/ObBpW9teRKpopajObCg69a314wpihfC
	 aFJA68Gqj3V4VDIhQWy7086ycWb4jymDWPGjABNZLoicgeZ2NQtaz1mvHh9pj42jfyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rcAiYFbv;
	arc=none smtp.remote-ip=95.215.58.201
Received: from mta1.migadu.com (out-201.mta1.migadu.com [95.215.58.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7F59606A31D
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 04:11:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7F59606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rcAiYFbv
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=bpIM53lhJK60bkD77wo6i8wKYERb1VFk5joKqC2gGdY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796962303; v=1; x=1797567103;
 b=rcAiYFbvZ5G7LieDHSVEStX2VY8bEVmtMLDV7PL7iZ9U0jt3/QAQYrcY3WGuBoVS9tQ1nanx
 kJlAJZAnE2avyxeo1jUpQ5QYubDHJhevSlwLoYaYG9MbepF1cHR2A4L4anAWYA6/1fy+s8Rk4pW
 NCRZCn4Y6T5OHZfVxZDfKRuo=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d0d2503dd2ffc7dd;
	Fri, 11 Dec 2026 04:11:43 +0000
X-Mizu-Trace-ID: d0d2503dd2ffc7dd
X-Migadu-Flow: FLOW_OUT
Message-ID: <dd5c1c7c-354b-42ce-9e71-25c76c044a75@linux.dev>
Date: Fri, 11 Dec 2026 12:11:32 +0800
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
Subject: Re: [PATCH bpf v2] bpf, sockmap: Disable the stream parser
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan <shuah@kernel.org>,
 Jakub Sitnicki <jakub@cloudflare.com>, Sechang Lim <rhkrqnwk98@gmail.com>,
 Michal Luczaj <mhal@rbox.co>, Mattia Meleleo <mattia.meleleo@coralogix.com>,
 Kuniyuki Iwashima <kuniyu@google.com>, linux-kernel@vger.kernel.org,
 netdev@vger.kernel.org, linux-kselftest@vger.kernel.org
References: <20261209094532.72177-1-jiayuan.chen@linux.dev>
 <DNHCB1ELJQSW.A9T0VTSJJKCI@gmail.com>
From: Jiayuan Chen <jiayuan.chen@linux.dev>
In-Reply-To: <DNHCB1ELJQSW.A9T0VTSJJKCI@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/11/26 4:37 AM, Alexei Starovoitov wrote:
> On Wed, Dec 09, 2026 at 01:44 AM Jiayuan Chen <jiayuan.chen@linux.dev> wrote:
>> The stream parser of sockmap keeps producing bugs, and the fixes for
>> them keep uncovering new ones [1]. A verdict prog works without a parser.
> 
> strparser is only one part of it.
> Let's disable both sockmap and strparser.
> 
> The numbers are the patches of your series in [1]:
> 
>   bug                                       this patch  diff below
>   ----------------------------------------  ----------  ----------
>   1: copied_seq passes rcv_nxt              gone        gone
>   1: recvmsg() moves copied_seq back        stays       gone
>   3: empty sk_msg blocks recvmsg()          stays       gone
>   4: UAF of psock->cork with two senders    stays       gone
>   5: old data after reconnect               stays       gone
>   6: redirect locks child before accept()   stays       gone
>   6: map free locks child before accept()   stays       stays
>   7: apply_bytes after a partial redirect   stays       gone
>   EPIPE on a bare FIN                       stays       gone
> 
> I think the maps have to stay. sk_lookup progs have no other way to pick
> a socket for bpf_sk_assign().
> 
>> Attaching a BPF_SK_SKB_STREAM_PARSER prog then fails with -EOPNOTSUPP,
> 
> So users will drop the parser and hit the last bug in the table.
> The verdict prog in map_sockmap.rst does:
> 
>   return bpf_sk_redirect_map(skb, &sock_map_rx, idx, 0);
> 
> With a parser it never sees a bare FIN. Without a parser:
> 
>   tcp_read_skb()               bare FIN, skb->len == 0
>     sk_psock_verdict_recv()    the prog redirects the skb
>   sk_psock_backlog()           on the target
>     ret = skb_send_sock()      0
>     if (ret <= 0)              EPIPE, clears SK_PSOCK_TX_ENABLED
> 
> After that the target drops every redirected skb. Eli reported it:
> https://lore.kernel.org/bpf/20261025-sockmap-bare-fin-v1-0-bb8feae7c4a7@eliskeggs.com/
> 
> create_sample_sockmap() in the same doc fails at its first attach now.
> Pls say in the doc that these progs are disabled.
> 
>> In selftests, remove sockmap_strp, which only tests the parser, and the
>> parser cases of sockmap_basic, sockmap_listen and test_sockmap. The
> 
> DENYLIST is enough for the bpf tree.
> Delete the tests together with the code in bpf-next.
> Same for "bench sockmap". Its --rx-strp fails with this patch already.
> 
>> -CONFIG_BPF_STREAM_PARSER=y
> 
> Three more files set it. Pls drop it there too:
> 
>   tools/testing/selftests/hid/config
>   arch/loongarch/configs/loongson32_defconfig
>   arch/loongarch/configs/loongson64_defconfig
> 
> Pls respin as [PATCH bpf v3] with all four attach types disabled.
> 
> The diff replaces your patch. The configs and the doc are missing.
> It compiles, netns_cookie.c with a stub skeleton. I didn't run it:
> 
> diff --git a/net/Kconfig b/net/Kconfig
> index 76ab44a..242b2d5 100644
> --- a/net/Kconfig
> +++ b/net/Kconfig
> @@ -357,10 +357,15 @@ config BQL
>  	select DQL
>  	default y
>  
> -config BPF_STREAM_PARSER
> -	bool "enable BPF STREAM_PARSER"
> +config BPF_SOCKMAP_PROGS
> +	bool "enable sk_skb and sk_msg programs on sockmap"
>  	depends on INET
>  	depends on BPF_SYSCALL
> +	depends on BROKEN
> +
> +config BPF_STREAM_PARSER
> +	bool "enable BPF STREAM_PARSER"
> +	depends on BPF_SOCKMAP_PROGS
>  	depends on CGROUP_BPF
>  	select STREAM_PARSER
>  	select NET_SOCK_MSG
> diff --git a/net/core/sock_map.c b/net/core/sock_map.c
> index ac62174..f3cb280 100644
> --- a/net/core/sock_map.c
> +++ b/net/core/sock_map.c
> @@ -1496,7 +1496,7 @@ static int sock_map_prog_link_lookup(struct bpf_map *map, struct bpf_prog ***ppr
>  	struct bpf_prog **cur_pprog;
>  	struct bpf_link **cur_plink;
>  
> -	if (!progs)
> +	if (!IS_ENABLED(CONFIG_BPF_SOCKMAP_PROGS) || !progs)
>  		return -EOPNOTSUPP;
>  
>  	switch (which) {
> diff --git a/tools/testing/selftests/bpf/DENYLIST b/tools/testing/selftests/bpf/DENYLIST
> index f748f2c..3898c95 100644
> --- a/tools/testing/selftests/bpf/DENYLIST
> +++ b/tools/testing/selftests/bpf/DENYLIST
> @@ -1,6 +1,18 @@
>  # TEMPORARY
>  # Alphabetical order
>  get_stack_raw_tp    # spams with kernel warnings until next bpf -> bpf-next merge
> +mptcp/sockmap
> +ns_current_pid_tgid_sk_msg
> +sockmap_basic/*channels
> +sockmap_basic/*msg*
> +sockmap_basic/*query
> +sockmap_basic/*recover*
> +sockmap_basic/*skb_verdict*
> +sockmap_basic/*zc
> +sockmap_listen/*orphan_child
> +sockmap_listen/*redir*
> +sockmap_redir
> +sockmap_strp
>  stacktrace_build_id
>  stacktrace_build_id_nmi
>  task_fd_query_rawtp
> diff --git a/tools/testing/selftests/bpf/prog_tests/netns_cookie.c b/tools/testing/selftests/bpf/prog_tests/netns_cookie.c
> index e00cd34..dcccfa0 100644
> --- a/tools/testing/selftests/bpf/prog_tests/netns_cookie.c
> +++ b/tools/testing/selftests/bpf/prog_tests/netns_cookie.c
> @@ -17,7 +17,7 @@ void test_netns_cookie(void)
>  	LIBBPF_OPTS(bpf_prog_attach_opts, opta);
>  	LIBBPF_OPTS(bpf_prog_detach_opts, optd);
>  	int server_fd = -1, client_fd = -1, cgroup_fd = -1;
> -	int err, val, ret, map, verdict, tc_fd;
> +	int err, val, ret, tc_fd;
>  	struct netns_cookie_prog *skel;
>  	uint64_t cookie_expected_value;
>  	socklen_t vallen = sizeof(cookie_expected_value);
> @@ -36,12 +36,6 @@ void test_netns_cookie(void)
>  	if (!ASSERT_OK_PTR(skel->links.get_netns_cookie_sockops, "prog_attach_sockops"))
>  		goto done;
>  
> -	verdict = bpf_program__fd(skel->progs.get_netns_cookie_sk_msg);
> -	map = bpf_map__fd(skel->maps.sock_map);
> -	err = bpf_prog_attach(verdict, map, BPF_SK_MSG_VERDICT, 0);
> -	if (!ASSERT_OK(err, "prog_attach_sk_msg"))
> -		goto done;
> -
>  	tc_fd = bpf_program__fd(skel->progs.get_netns_cookie_tcx);
>  	err = bpf_prog_attach_opts(tc_fd, loopback, BPF_TCX_INGRESS, &opta);
>  	if (!ASSERT_OK(err, "prog_attach_tcx"))
> @@ -75,13 +69,6 @@ void test_netns_cookie(void)
>  		goto cleanup_tc;
>  
>  	ASSERT_EQ(val, cookie_expected_value, "cookie_value_sockops");
> -
> -	err = bpf_map_lookup_elem(bpf_map__fd(skel->maps.sk_msg_netns_cookies),
> -				  &client_fd, &val);
> -	if (!ASSERT_OK(err, "map_lookup(sk_msg_netns_cookies)"))
> -		goto cleanup_tc;
> -
> -	ASSERT_EQ(val, cookie_expected_value, "cookie_value_sk_msg");
>  	ASSERT_EQ(skel->bss->tcx_init_netns_cookie, cookie_expected_value, "cookie_value_init_tcx");
>  	ASSERT_EQ(skel->bss->tcx_netns_cookie, cookie_expected_value, "cookie_value_tcx");
>  	ASSERT_EQ(skel->bss->cgroup_skb_init_netns_cookie, cookie_expected_value, "cookie_value_init_cgroup_skb");
> diff --git a/tools/testing/selftests/bpf/test_maps.c b/tools/testing/selftests/bpf/test_maps.c
> index 6a2641e..6605372 100644
> --- a/tools/testing/selftests/bpf/test_maps.c
> +++ b/tools/testing/selftests/bpf/test_maps.c
> @@ -907,6 +907,10 @@ static void test_sockmap(unsigned int tasks, void *data)
>  
>  	err = bpf_prog_attach(parse_prog, map_fd_rx,
>  		      BPF_SK_SKB_STREAM_PARSER, 0);
> +	if (err == -EOPNOTSUPP) {
> +		skips++;
> +		goto out_close;
> +	}
>  	if (err) {
>  		printf("Failed stream parser bpf prog attach\n");
>  		goto out_sockmap;
> @@ -1124,6 +1128,7 @@ static void test_sockmap(unsigned int tasks, void *data)
>  		goto out_sockmap;
>  	}
>  
> +out_close:
>  	/* Test map close sockets and empty maps */
>  	for (i = 0; i < 6; i++) {
>  		bpf_map_delete_elem(map_fd_tx, &i);
> 
> pw-bot: cr


sk_skb verdict and sk_msg have real users, so I'd rather not disable
them. How about disabling only strparser here, and fixing the bare FIN
case with Eli's patch? The rest of the table is not strparser related,
I can resend those fixes without the strparser parts.



