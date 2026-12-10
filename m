Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935040;
	b=K8drffqFl+eC+ZuL0OHwo+uriqC0eoRGsPvppJZdYnFEpoTWw5u/BRQMcGeyOARep22m
	 D6vdJXx9BbgNboRoF4Mk29L4ufCbiWulPuok1KRTO5tpJ1Z4mNlkBCJ48Iz1pZM1Bu8k4
	 fmx0hhf0lL0I325rS1MQHC2sYRQ5rxMZo7kF9x+KdOWV6JVItvadiF2yqgaTwE0CaPcmh
	 Q6vSaBx5RDPn7GtexLSTIo6chZHII6Oe/V1AvZUsgYgjhK/8hT3Z3XviPit2dWdesB+PE
	 fmdYjnDqYygjAhx/GuQjDIIBlwhxAtChkxtJRkWhz/Tg6ek283HEYBIRWP/01EcZLlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935040;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=FREmIyrZXipYIxDIHGFzrjs0MgkASuAyqWbsVu3UiKw=;
	b=kuXfDHQFxzn3Naq35GOxmM6dcchHZoy/wHf6X4oWeIsgOa4Fb9hkvuQxhOsImOnTC4SH
	 dIaFIvtR9MvOSvlejD72crts/zN44KXHqzotPQirXcGlT0RQpZlvbAWakI6WMvwwkehwf
	 HSKneoq1FoqeKBlXLSAtiTvG0DQU1OL5dDWttS363uLsC+Wz4S/2isPmITu8ERj7YVKlJ
	 uTqk4/J/BjCjXvivwAkjT3B0qVd3rOMy9KE3+Jd6JVn/YwQsrdjETlUp5LLd6X0PGTPvj
	 scVgISbqJ16z1wArq1Gi1jUQQV/CkdHVw1FxYtPmgFrYnM9rkg3Gi8iN/w1WStK2HRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XBDTDK+8;
	arc=none smtp.remote-ip=209.85.221.175
Received: from mail-vk1-f175.google.com (mail-vk1-f175.google.com [209.85.221.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8812D606A684
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 20:37:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8812D606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XBDTDK+8
Received: by mail-vk1-f175.google.com with SMTP id 71dfb90a1353d-5f01145a64bso75440e0c.2
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 12:37:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796935039; x=1797539839; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FREmIyrZXipYIxDIHGFzrjs0MgkASuAyqWbsVu3UiKw=;
        b=XBDTDK+8eyxHAGziMLpout3SgxDosJmmAqWna8ux4q06Ej3xxyVCMyzcyd8KnaDBep
         ViJGaTwkjPn0P1inHMdNC8mu5ltlIz3+aDHPfiJOaSnK6ICfkqGC08pSVjJIRUudIgDj
         tQlzEFy/X8VNTpdPe1pAroLCKJBIh9Fm0Az+ENSjyLtPXIgL2ao0t9Oyf8KWz/j3QBCZ
         7Vz95SXsh5QlTVOJy2gMxBzBusLPR53RyRHVbkg45yE1sS2HmCD9369gmO69mJe+s/mr
         MYwRVG3FoJBnHJA8wXyTDgL7YBX7N8mmxGeNJvyrae3SqDNo4RwMZ0AZfN4pbWwyhzW2
         NCBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796935039; x=1797539839;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FREmIyrZXipYIxDIHGFzrjs0MgkASuAyqWbsVu3UiKw=;
        b=dzWOsNuGWgcEjiX1Ax12d0lZtlbmdnlK1PCUBLym7sg62PkaxBkNJLSggNXvHJ39/A
         woGU6dOo4kVRMC8xwT9s1YLGtEhjwsldJPhMyFssa0thax/v2FGwAUYGH7PHfdI7a/WD
         vFRe6GbrbS+WKQ5NHYd+8fI92eiCTwmjKysh0UX/p5sMMJKFCQV+c74xo+k36md70kur
         wcaxmuecZJVZtx/XYZuWr4NRdBQwlIbIQovf/tDIW9S88mUv9FeeZ1FiMDmgguyYvWNJ
         4bIgh3OHzwKHdbKNNSCXXhOPmA11YEp2JlD1q/wFBNo7aTtMMGOzmE9LE1oycX/SiIvT
         /+IQ==
X-Forwarded-Encrypted: i=1; AL+hErHFtxSQvcCSdbT18OuGNCJDsEfIPnQ+6HcpUNRxGZUkNWFt3x8ztLh4+Wgao1qj7GfQvrk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXLg5vBWU8tHf6QTCN8qc+Da2w/DzIWzo821b/NHPIgI9KxneI
	ZnugNLALawR9lU/wKjZOC20Cw1QXcpVcwYadwy6OqgFLGlsLERyc3r07
X-Gm-Gg: AZFdTZc8/7HvWKGxdH6lBCpkMjKUvi6JAvyHNNK8I9m43pspbwoy7R7lGkSoWwqziTw
	e8DX52xW9JI5DuXsZ90DcDB+rGl3q0+gdLWxgsWRjBQg5VDbJh7e3EX/682OJeSH2XznUVPJNIo
	SugyCAeyTB6IVou9k2f2m0zMTvmmHdaKBaLKdQYQC1c11nwZwg0E0517zcS5Ln61iTz8AsPKoit
	mOu75t0rqnuyHdvD2nx21L6VTYILJn8ASxgMZmNj/Y5bhBNZf2EkeRKZy76vvHYpbFfwLVJ3Mbs
	SQHtPi/wIyDRSsbp7X8etfKSiYDcOB3vSV+mf72SDqfazPilJJKJpdzfhpmMhQs1yuJ4tNZ3EIo
	yFWGVWaMgYQ9j1muLIF4JCQn5fYqivKzLOoSQvX2Sh/I46eSMVEf4L5kChyDD4UUUSQu13cws7A
	gTkRCjSoUqukdla4LNcqInQkY5o4hk3F/7jh4wg4sjyoZE0INd0fz0rold5LgyHMC7YSwHcbZ3X
	WMxnkEOpp5aOPrbE3RxyUdS4HoUXvtm+mDgIaSDhBRckbaNBfX00JJuol5YWDJqeUAPMOVjAZZ+
	WcefVwlkO1uKiU6M1X1XIrgRqpToH9W24miBxeI+E1yEDeKgs/rN6S8Vgt2ba9ARpzn55G7V35a
	ixj1jlmCVSlFH28Vv61snvfnRsE269JkLh77mF5zzkiZdtlyy6VVedRE=
X-Received: by 2002:a05:6122:312a:b0:5f0:4b92:93ff with SMTP id 71dfb90a1353d-5f06766977cmr562965e0c.20.1796935039269;
        Thu, 10 Dec 2026 12:37:19 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f067a5622csm207280e0c.4.2026.12.10.12.37.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:37:18 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 12:37:11 -0800
Message-Id: <DNHCB1ELJQSW.A9T0VTSJJKCI@gmail.com>
To: "Jiayuan Chen" <jiayuan.chen@linux.dev>, <bpf@vger.kernel.org>
Cc: "David S. Miller" <davem@davemloft.net>, "Eric Dumazet"
 <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo Abeni"
 <pabeni@redhat.com>, "Willem de Bruijn" <willemb@google.com>, "Simon
 Horman" <horms@kernel.org>, "Daniel Borkmann" <daniel@iogearbox.net>,
 "Andrii Nakryiko" <andrii@kernel.org>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Martin
 KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong
 Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Shuah Khan" <shuah@kernel.org>, "Jakub
 Sitnicki" <jakub@cloudflare.com>, "Sechang Lim" <rhkrqnwk98@gmail.com>,
 "Michal Luczaj" <mhal@rbox.co>, "Mattia Meleleo"
 <mattia.meleleo@coralogix.com>, "Kuniyuki Iwashima" <kuniyu@google.com>,
 <linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH bpf v2] bpf, sockmap: Disable the stream parser
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
In-Reply-To: <20261209094532.72177-1-jiayuan.chen@linux.dev>
References: <20261209094532.72177-1-jiayuan.chen@linux.dev>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 09, 2026 at 01:44 AM Jiayuan Chen <jiayuan.chen@linux.dev> wrote:
> The stream parser of sockmap keeps producing bugs, and the fixes for
> them keep uncovering new ones [1]. A verdict prog works without a parser.

strparser is only one part of it.
Let's disable both sockmap and strparser.

The numbers are the patches of your series in [1]:

  bug                                       this patch  diff below
  ----------------------------------------  ----------  ----------
  1: copied_seq passes rcv_nxt              gone        gone
  1: recvmsg() moves copied_seq back        stays       gone
  3: empty sk_msg blocks recvmsg()          stays       gone
  4: UAF of psock->cork with two senders    stays       gone
  5: old data after reconnect               stays       gone
  6: redirect locks child before accept()   stays       gone
  6: map free locks child before accept()   stays       stays
  7: apply_bytes after a partial redirect   stays       gone
  EPIPE on a bare FIN                       stays       gone

I think the maps have to stay. sk_lookup progs have no other way to pick
a socket for bpf_sk_assign().

> Attaching a BPF_SK_SKB_STREAM_PARSER prog then fails with -EOPNOTSUPP,

So users will drop the parser and hit the last bug in the table.
The verdict prog in map_sockmap.rst does:

  return bpf_sk_redirect_map(skb, &sock_map_rx, idx, 0);

With a parser it never sees a bare FIN. Without a parser:

  tcp_read_skb()               bare FIN, skb->len == 0
    sk_psock_verdict_recv()    the prog redirects the skb
  sk_psock_backlog()           on the target
    ret = skb_send_sock()      0
    if (ret <= 0)              EPIPE, clears SK_PSOCK_TX_ENABLED

After that the target drops every redirected skb. Eli reported it:
https://lore.kernel.org/bpf/20261025-sockmap-bare-fin-v1-0-bb8feae7c4a7@eliskeggs.com/

create_sample_sockmap() in the same doc fails at its first attach now.
Pls say in the doc that these progs are disabled.

> In selftests, remove sockmap_strp, which only tests the parser, and the
> parser cases of sockmap_basic, sockmap_listen and test_sockmap. The

DENYLIST is enough for the bpf tree.
Delete the tests together with the code in bpf-next.
Same for "bench sockmap". Its --rx-strp fails with this patch already.

> -CONFIG_BPF_STREAM_PARSER=y

Three more files set it. Pls drop it there too:

  tools/testing/selftests/hid/config
  arch/loongarch/configs/loongson32_defconfig
  arch/loongarch/configs/loongson64_defconfig

Pls respin as [PATCH bpf v3] with all four attach types disabled.

The diff replaces your patch. The configs and the doc are missing.
It compiles, netns_cookie.c with a stub skeleton. I didn't run it:

diff --git a/net/Kconfig b/net/Kconfig
index 76ab44a..242b2d5 100644
--- a/net/Kconfig
+++ b/net/Kconfig
@@ -357,10 +357,15 @@ config BQL
 	select DQL
 	default y
 
-config BPF_STREAM_PARSER
-	bool "enable BPF STREAM_PARSER"
+config BPF_SOCKMAP_PROGS
+	bool "enable sk_skb and sk_msg programs on sockmap"
 	depends on INET
 	depends on BPF_SYSCALL
+	depends on BROKEN
+
+config BPF_STREAM_PARSER
+	bool "enable BPF STREAM_PARSER"
+	depends on BPF_SOCKMAP_PROGS
 	depends on CGROUP_BPF
 	select STREAM_PARSER
 	select NET_SOCK_MSG
diff --git a/net/core/sock_map.c b/net/core/sock_map.c
index ac62174..f3cb280 100644
--- a/net/core/sock_map.c
+++ b/net/core/sock_map.c
@@ -1496,7 +1496,7 @@ static int sock_map_prog_link_lookup(struct bpf_map *map, struct bpf_prog ***ppr
 	struct bpf_prog **cur_pprog;
 	struct bpf_link **cur_plink;
 
-	if (!progs)
+	if (!IS_ENABLED(CONFIG_BPF_SOCKMAP_PROGS) || !progs)
 		return -EOPNOTSUPP;
 
 	switch (which) {
diff --git a/tools/testing/selftests/bpf/DENYLIST b/tools/testing/selftests/bpf/DENYLIST
index f748f2c..3898c95 100644
--- a/tools/testing/selftests/bpf/DENYLIST
+++ b/tools/testing/selftests/bpf/DENYLIST
@@ -1,6 +1,18 @@
 # TEMPORARY
 # Alphabetical order
 get_stack_raw_tp    # spams with kernel warnings until next bpf -> bpf-next merge
+mptcp/sockmap
+ns_current_pid_tgid_sk_msg
+sockmap_basic/*channels
+sockmap_basic/*msg*
+sockmap_basic/*query
+sockmap_basic/*recover*
+sockmap_basic/*skb_verdict*
+sockmap_basic/*zc
+sockmap_listen/*orphan_child
+sockmap_listen/*redir*
+sockmap_redir
+sockmap_strp
 stacktrace_build_id
 stacktrace_build_id_nmi
 task_fd_query_rawtp
diff --git a/tools/testing/selftests/bpf/prog_tests/netns_cookie.c b/tools/testing/selftests/bpf/prog_tests/netns_cookie.c
index e00cd34..dcccfa0 100644
--- a/tools/testing/selftests/bpf/prog_tests/netns_cookie.c
+++ b/tools/testing/selftests/bpf/prog_tests/netns_cookie.c
@@ -17,7 +17,7 @@ void test_netns_cookie(void)
 	LIBBPF_OPTS(bpf_prog_attach_opts, opta);
 	LIBBPF_OPTS(bpf_prog_detach_opts, optd);
 	int server_fd = -1, client_fd = -1, cgroup_fd = -1;
-	int err, val, ret, map, verdict, tc_fd;
+	int err, val, ret, tc_fd;
 	struct netns_cookie_prog *skel;
 	uint64_t cookie_expected_value;
 	socklen_t vallen = sizeof(cookie_expected_value);
@@ -36,12 +36,6 @@ void test_netns_cookie(void)
 	if (!ASSERT_OK_PTR(skel->links.get_netns_cookie_sockops, "prog_attach_sockops"))
 		goto done;
 
-	verdict = bpf_program__fd(skel->progs.get_netns_cookie_sk_msg);
-	map = bpf_map__fd(skel->maps.sock_map);
-	err = bpf_prog_attach(verdict, map, BPF_SK_MSG_VERDICT, 0);
-	if (!ASSERT_OK(err, "prog_attach_sk_msg"))
-		goto done;
-
 	tc_fd = bpf_program__fd(skel->progs.get_netns_cookie_tcx);
 	err = bpf_prog_attach_opts(tc_fd, loopback, BPF_TCX_INGRESS, &opta);
 	if (!ASSERT_OK(err, "prog_attach_tcx"))
@@ -75,13 +69,6 @@ void test_netns_cookie(void)
 		goto cleanup_tc;
 
 	ASSERT_EQ(val, cookie_expected_value, "cookie_value_sockops");
-
-	err = bpf_map_lookup_elem(bpf_map__fd(skel->maps.sk_msg_netns_cookies),
-				  &client_fd, &val);
-	if (!ASSERT_OK(err, "map_lookup(sk_msg_netns_cookies)"))
-		goto cleanup_tc;
-
-	ASSERT_EQ(val, cookie_expected_value, "cookie_value_sk_msg");
 	ASSERT_EQ(skel->bss->tcx_init_netns_cookie, cookie_expected_value, "cookie_value_init_tcx");
 	ASSERT_EQ(skel->bss->tcx_netns_cookie, cookie_expected_value, "cookie_value_tcx");
 	ASSERT_EQ(skel->bss->cgroup_skb_init_netns_cookie, cookie_expected_value, "cookie_value_init_cgroup_skb");
diff --git a/tools/testing/selftests/bpf/test_maps.c b/tools/testing/selftests/bpf/test_maps.c
index 6a2641e..6605372 100644
--- a/tools/testing/selftests/bpf/test_maps.c
+++ b/tools/testing/selftests/bpf/test_maps.c
@@ -907,6 +907,10 @@ static void test_sockmap(unsigned int tasks, void *data)
 
 	err = bpf_prog_attach(parse_prog, map_fd_rx,
 		      BPF_SK_SKB_STREAM_PARSER, 0);
+	if (err == -EOPNOTSUPP) {
+		skips++;
+		goto out_close;
+	}
 	if (err) {
 		printf("Failed stream parser bpf prog attach\n");
 		goto out_sockmap;
@@ -1124,6 +1128,7 @@ static void test_sockmap(unsigned int tasks, void *data)
 		goto out_sockmap;
 	}
 
+out_close:
 	/* Test map close sockets and empty maps */
 	for (i = 0; i < 6; i++) {
 		bpf_map_delete_elem(map_fd_tx, &i);

pw-bot: cr
