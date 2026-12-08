Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734701;
	b=XQ7dHxC4ZGQvvgnWV2NomOpjgrwTa8bBp1egk8yLC1UzctjWx8c/4v4IHPWpvU7XAr6g
	 uf+ktkU7nDHRhYzp//uJMWyQqOp/hx6xNYn9u8osrf0t2KtGqf9hs4su6otwXJPhX8m57
	 wMrj5J+pAe37ZYoApZs00Xh0jez1AuJwcmER5iBjoWz7ZFKRSjZk9yenKKgacxkkfID2j
	 wI13D5Fi+vBpRvRuT7qG6f5SeVsFR39L9ITGndTufUIN7j9J4w28BHjugYKFtCvgyt7Lf
	 2wFvwA9jBcCxyJ1SvpJRQcBO/7QE0aF/Y2Re3ncQnW+gOWlHBZquiRxCImoGBsxNrYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734701;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JTyWn+0XPz7tUTJmS5TrPTWEVWBEPWA1Ei/HEU9MaBI=;
	b=AXkKJdcWlL7CETmGLOOvC8i/Uh5i7u4hkA55hVrw+b3Yee3vpqSXACO3AgJj8KKXnopO
	 8N5xS9H7ESdBbyF64ReuuwThTzhr2wqQfIVFHWv9MztXhrKj5wCOJmtgTmnTSRmoQVr65
	 oOtlKz4dLal5gdqkm+TBZ/faG3l2znUuflAu2URLRZW2QG+ter600EUoz3I7h/uEi6pYA
	 EHHJOBebOeVXCDdxTuIvdazm4lP7Fslb2VOPMQdoaxbgLooxawdKk2lgNI4AuiwO0GNq9
	 FGUPBwstogBpdNWkMVRdJPqzPkIm28vyxySiK2sxwF0nRUbE8NnoPZTXlTE0zwv4Q0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AEheTY6v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4586C606A33C
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 12:58:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AEheTY6v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D31051F00936;
	Tue,  8 Dec 2026 12:58:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796734700;
	bh=JTyWn+0XPz7tUTJmS5TrPTWEVWBEPWA1Ei/HEU9MaBI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AEheTY6vAWLQ8jaSRR22T/6rSwr6rrAn4CA17YKAk1zCqeLND97+5Srcdh4HhZHi1
	 CHdcq8ZHDSinWO67+b1C2CGEM73FCOZ6D2JwyBAdHc44D5H0NSeXe8a1Xi/wWJmR6d
	 aeobUexENzjmc9b5BruiXXWY3ErswDYQ4Mplk0iPNSphrRVureAdRnucOiMBXipC+i
	 xuhLKvvOjxE3z9Olf/TGsXmtXd9Kiz4+qXIF3Xw1Z+3tA6nSLUE7F16HWirSCPuKWe
	 zsxNKYtJnaAdoRBvpqjsV8dqiXvBrpFpTqna3bPxWyk+d2g2kz/Sx8I+DHlT0eNX5i
	 pE1LIuxys4zGg==
Message-ID: <sashiko-outbox-256547@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2 03/10] selftests/bpf: Test passing metadata
 across veth and GRE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jakub Sitnicki" <jakub@cloudflare.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261207-bpf-meta-gated-tracepoints-v2-3-2a3082d3420e@cloudflare.com>
References: <20261207-bpf-meta-gated-tracepoints-v2-0-2a3082d3420e@cloudflare.com>
 <20261207-bpf-meta-gated-tracepoints-v2-3-2a3082d3420e@cloudflare.com>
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
Date: Tue, 08 Dec 2026 12:58:20 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] bpf: 32-bit stack overflow in is_map_empty() and
  reset_skb_trace_test_state()
- [Low] bpf: stale skb_ext comments in test_skb_trace__veth() and
  test_skb_trace__gre()
- [Low] selftests/bpf: duplicated verify logic and redundant test_pass
  reset
--

commit 948fdf4db78e1f6b38654af45eaa92586b2e52f4
Author: Jakub Sitnicki <jakub@cloudflare.com>

selftests/bpf: Test passing metadata across veth and GRE

This commit adds the survives_veth and survives_gre subtests to
test_skb_trace_basic() to verify passing skb-keyed metadata across veth
netns forwarding and GRE tunnel encap/decap with gated skb tracepoint
reclamation.

> diff --git a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.=
c b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
> index 6adbe31cdf707..c32b6e89d6360 100644
> --- a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
> +++ b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c

[ ... ]

> @@ -749,6 +753,192 @@ static void test_skb_trace__tuntap(struct test_xdp_=
meta *skel)
>  	bpf_link__destroy(link);
>  }
> =20
> +/* Test if skb_ext survives veth cross-netns forward */
> +static void test_skb_trace__veth(struct test_xdp_meta *skel)

[Severity: Low]
Are the skb_ext references in this comment and the three comments in
test_skb_trace__gre() stale?

tc_meta_write, tc_meta_read, and skb_free stash metadata in meta_map
keyed by the sk_buff address and use bpf_trace_skb() rather than
skb_ext.  skb_scrub_packet() actually calls skb_ext_scrub(skb) on
cross-netns and tunnel paths, so the comments describe the opposite of
what the test exercises.

[ ... ]

> +	reset_skb_trace_test_state(skel);

[Severity: Low]
Can reset_skb_trace_test_state() and is_map_empty() overflow the stack
on 32-bit userspace builds?

Both helpers (called from test_skb_trace__veth() and
test_skb_trace__gre()) declare a local void *key and pass &key to
bpf_map_get_next_key(), and reset_skb_trace_test_state() also passes
&key to bpf_map_delete_elem().

Because meta_map uses __type(key, struct __sk_buff *) for the 64-bit
BPF ISA, map->key_size is 8 bytes on every architecture.  On 32-bit
builds, a non-empty meta_map causes bpf_map_get_next_key() to overflow
key by 4 bytes and bpf_map_delete_elem() to read 4 bytes past it.

Declaring key as __u64 matches the map key size on all architectures.

[ ... ]

> +	skel->bss->test_pass =3D false;
> +
> +	ret =3D send_test_packet(tx_ifindex);
> +	if (!ASSERT_OK(ret, "send_test_packet"))
> +		goto close;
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
This isn't a bug, but skel->bss->test_pass is already cleared by
reset_skb_trace_test_state(), and this entire send/poll/drain block is
duplicated verbatim in test_skb_trace__gre().  Extracting it into a
shared helper would avoid repeating the boilerplate.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-bpf-meta-g=
ated-tracepoints-v2-0-2a3082d3420e@cloudflare.com?part=3D3
