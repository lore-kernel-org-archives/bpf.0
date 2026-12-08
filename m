Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734707;
	b=HeNUQQrjymhLXTlTJgXEoSuEpWVV49kv1wiJ8Oc9G5LD50IjVvCS9MAJm1Eqyo1Pg14+
	 rxxRji8FmGRKdbvJWg2llxQ6O6fwOsHkG64r7WUdue/q8MZsLhLbRdEXLz14lhBxuBIB8
	 rQDfl+uc+7j8IUOyziFdAGbFn6eFyIfl/SKGbEhhy84EZPzvvaTLJ/xZ21qDKsLtKdwgq
	 4ekHVJ3Rgu6ZyrWh1+pFX2KKNmKCoP71U/Hy8j6Hoy2J2bpE0ttraA+P780uoLm9LiI7c
	 HhtMpUudmcSj8Iir/T4fL8io7hqdwqeDItxRvziL5W5arKGzCb5BVDoUZ117uaRXNcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734707;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Y6f8SkctC1HcH6ohffkFS0j1KO2BLasefbVWwB5+s+A=;
	b=imlR78+jquoq9omd3/+YworWAezE1hvFBkVTBPOU5uTG6lDEARFdnnY4ea/+7wphIEmG
	 rYBITTvH7IEpyQbREhxMwqrpfb0WZe2HL4vGs85N4OYY7whbcKzF3H/plFlO0iE4GchXv
	 oaHjzM0TLKCIcozEQO0tbm5CCf6WCU5El0LAvyrGtPkjsGuJ/hAgSD7UeuHlSTd1scJf0
	 qdPPOc3yXye0B+SEYEiXzIelfXxiv/zS+J6qQt81WZiw7vl4NY0QbFh4ACCwt3Ajbewer
	 KejfWDlKSCGd7GXUzAyIm2Dgg48X+su3+Hx3ocqzR5MPgs756liCJxwOJOh8KO62UyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CQKoWCo0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 874D2606A336
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 12:58:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CQKoWCo0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CF931F00936;
	Tue,  8 Dec 2026 12:58:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796734707;
	bh=Y6f8SkctC1HcH6ohffkFS0j1KO2BLasefbVWwB5+s+A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CQKoWCo0bJ/CK/PKZbBDHePmH/ALbW4Uzv1PwPIk4LbukYc5zvhTTMGz9UqFuzr83
	 5IyNgoNYgcedWyjzQsixPCUHvHSMN+55SKQrNdluNEIpYulImtveFNvVn8S32URAzQ
	 neebXwHyjzX/KbHJ2vvyIUMVtjE5ZpXgnR/IiF+97vyWbMi2B426tf6G+VCHkY442t
	 fuCOS8gXV0MGQe88YvD5+io4pPxvQ1c6Ijzm4Fr66vH0BePAGkLz+2AXYq60rJWSjr
	 lEzts4hmZ3dX0U06iytsVJpvkCHIAYDmOzzqhCQV11VolhLnoPdOEV7eZMzkyQs+dR
	 sASw7tUu4M94w==
Message-ID: <sashiko-outbox-256554@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2 10/10] selftests/bpf: Test passing metadata
 to sk_skb stream verdict hook
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jakub Sitnicki" <jakub@cloudflare.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261207-bpf-meta-gated-tracepoints-v2-10-2a3082d3420e@cloudflare.com>
References: <20261207-bpf-meta-gated-tracepoints-v2-0-2a3082d3420e@cloudflare.com>
 <20261207-bpf-meta-gated-tracepoints-v2-10-2a3082d3420e@cloudflare.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 12:58:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] bpf: unsynchronized reverse TCP ACK race in
  test_skb_trace__sk_skb()
--

commit a6e173a50ca0a11739d1bb8b76ccb88e8f21092f
Author: Jakub Sitnicki <jakub@cloudflare.com>

selftests/bpf: Test passing metadata to sk_skb stream verdict hook

This commit adds the tc_to_sk_skb subtest to xdp_context_test_run,
verifying that metadata stashed in a BPF map by a TC ingress program on
loopback can be read by an sk_skb/stream_verdict program attached to a
sockmap.

> diff --git a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.=
c b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
> index 90811cbe763ff..7c68532be4dcd 100644
> --- a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
> +++ b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
> @@ -1643,6 +1643,102 @@ static void test_skb_trace__seg6local(struct test=
_xdp_meta *skel)

[ ... ]

> +static void test_skb_trace__sk_skb(struct test_xdp_meta *skel)
> +{

[ ... ]

> +	n =3D send(p1, test_payload, TEST_PAYLOAD_LEN, 0);
> +	if (!ASSERT_EQ(n, TEST_PAYLOAD_LEN, "send"))
> +		goto cleanup_pair;
> +
> +	n =3D recv_timeout(c1, buf, sizeof(buf), MSG_DONTWAIT, IO_TIMEOUT_SEC);
> +	ASSERT_EQ(n, TEST_PAYLOAD_LEN, "recv");
> +
> +	/* Poll every 10 msec up to 1 sec */
> +	for (i =3D 0; i < 100 && !skel->bss->test_pass; i++)
> +		usleep(10000);
> +	ASSERT_TRUE(skel->bss->test_pass, "test_pass");
> +
> +	/* Wait for all tracked skbs to be freed */
> +	for (i =3D 0; i < 100 && skel->bss->tracked_count > 0; i++)
> +		usleep(10000);
> +	ASSERT_EQ(skel->bss->tracked_count, 0, "tracked_count");
> +	ASSERT_TRUE(is_map_empty(skel->maps.meta_map), "stash drained");

[Severity: Low]
Can the reverse TCP ACK skb race with the tracked_count and meta_map
drain assertions here?  tc_meta_write_port() matches both sport and dport
against target_port, so it tags both the p1-to-c1 data skb (S1) and the
reverse c1-to-p1 ACK skb (S2) queued in tcp_rcv_established().

If loopback softirq processing of S2 is deferred to ksoftirqd (for
example when process_backlog() hits its quota under load), the test
thread can receive and free S1 before tc_meta_write_port() runs on S2:

CPU0 (ksoftirqd)                  CPU1 (test thread)
tcp_rcv_established(c1, S1)
  __tcp_ack_snd_check()
    enqueue_to_backlog(S2)
  tcp_data_ready(c1)
    sk_skb_meta_read(S1)
      test_pass =3D true
                                  recv_timeout(c1, ...)
                                    __sk_msg_recvmsg()
                                      consume_skb(S1) -> skb_free(S1)
                                        tracked_count-- (1 -> 0)
                                  /* tracked_count =3D=3D 0, exits poll loo=
p */
__netif_receive_skb(S2)
  tc_meta_write_port(S2)
    write_meta(S2)
      bpf_map_update_elem(...)
                                  ASSERT_EQ(tracked_count, 0)
                                  ASSERT_TRUE(is_map_empty(...)) <-- fails
      tracked_count++ (0 -> 1)

Because write_meta() inserts S2 into meta_map before incrementing
tracked_count, the test thread can exit the tracked_count polling loop
while S2 is still in flight and spuriously fail either the is_map_empty()
or tracked_count =3D=3D 0 assertion.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-bpf-meta-g=
ated-tracepoints-v2-0-2a3082d3420e@cloudflare.com?part=3D10
