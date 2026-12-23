Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798053021;
	b=PV6GIZGYJ4ixy5H+Hnx0DQNmIhPqttJ2nCWVTJLf6FAZVIt6w7KGKZMO/26gY2OQ/+BK
	 UIpbc4wmokG5QJfU3cEs1lil8oBhqqwIrMkedtDK0QBD06L4JENKApgUUW///NfRqCeOa
	 GYEVkObXIiDDVFmdl0XmFztbLjD5OEWLE0H6H98g+gIBDWM/Kil605TMz8TfBMd3glTN/
	 Jz1o30c9nOzxPVjbnKoF62FZhtNpHu85MdNoW8IHQMwvET3gAJqtP4nbABr6OZcOI0ihi
	 sMU0QzWkp1/U05cTUuy/VnaGCAm45sPMgRTayJ1KUNw38E4fPy9i+I/EYPdALg2+DCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798053021;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EDISw4hGhn4i0n6fI0QgZUHqX54yJbR+vguniOPdWaM=;
	b=z/FpI8AJQDF9+9j9/PuHuaV+NYiN7nuXR7qlKU96c192oGboywsPReBfoJvZzaWmGbJ9
	 XDMz5Yd1/vzDM1fjWJQ8ICZHb6PZIHJJjTT9EyMEmNMqkiiLlKfdB1vJONDYZr4KIkdgy
	 xFv32An6cI4D90pl04lbNB6PiUrQwnNZyBNO2FLgOuLZta199wfzSH+NmbvU71rPhJhp/
	 qqVyqItNXCX4qwURmRGO21bLuARWbcTNUSq/Ha8vxrG7WfTTrabOyGIbZBb3cRJ0YlO2b
	 gYHuRcCATLqAHHvdBAw1+4RXUO4Y3zFC3HKRgJAKSgtVj+C0go7mGxPtP5NvI21dBHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dP7Fk054;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47D61606A31A
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 19:10:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dP7Fk054
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E89371F000D9;
	Wed, 23 Dec 2026 19:10:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798053021;
	bh=EDISw4hGhn4i0n6fI0QgZUHqX54yJbR+vguniOPdWaM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dP7Fk054Cq5zBn46U0uZUeVhVtuvfxueXEZySuSRespYiEY67kYgcV9yfhgMR2Gc/
	 RDkkOPXDKyMRwFvWoYoZAqe+xtLaxZxCPdUaFzFqT2UVL/j2vC/BNGz8fglX8h22Q/
	 2oEgC0F/+gRkmg55IE1YescMExKwoTzYyYlGXBiktIBk7dwpQRoPNKlyJvkpZvQoAM
	 MWZ2vFMXJi7NEGvhwnh4a1qxeZrQ7tYdClCsJQ36X4cLR/zz3+R0LPxQJP01CFraZt
	 b0UB0BKFxV9RP+X/5CThoFRWOthYbpWkHayNmZSrY4ysUcm8UDrmgIP1NCGa8Uhewt
	 8/UrM4xReEZcA==
Message-ID: <sashiko-outbox-286543@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2 2/2] selftests/bpf: test local delivery after
 End.DT6 decapsulation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Keon-Hyeong" <leegun25@proton.me>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261222190943.162435-2-leegun25@proton.me>
References: <20261222190943.162435-1-leegun25@proton.me>
 <20261222190943.162435-2-leegun25@proton.me>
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
Date: Wed, 23 Dec 2026 19:10:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/bpf: end_dt6_local misses seg6_reset_ip6cb() and cb
  save/restore
--

commit b63d9a88ba46fcd0cc615199dc4dffa1a97a4129
Author: Lee Keon-Hyeong <leegun25@proton.me>

selftests/bpf: test local delivery after End.DT6 decapsulation

This commit adds an end_dt6_local subtest to lwt_seg6local that
verifies local UDP delivery in NS5 via a VRF local route after End.BPF
End.DT6 decapsulation.

> diff --git a/tools/testing/selftests/bpf/prog_tests/lwt_seg6local.c b/too=
ls/testing/selftests/bpf/prog_tests/lwt_seg6local.c
> index 1b25d5c5f8fb8..4b7efb2e39b7f 100644
> --- a/tools/testing/selftests/bpf/prog_tests/lwt_seg6local.c
> +++ b/tools/testing/selftests/bpf/prog_tests/lwt_seg6local.c

[ ... ]

> @@ -125,11 +138,24 @@ void test_lwt_seg6local(void)
>  	if (!ASSERT_OK(setup(), "setup"))
>  		goto out;
> =20
> -	nstoken =3D open_netns(ns6);
> -	if (!ASSERT_OK_PTR(nstoken, "open ns6"))
> +	if (local_dt6) {
> +		SYS(out, "ip -n %s5 link add vrf-dt6 type vrf table 118", NETNS_BASE);
> +		SYS(out, "ip -n %s5 link set dev vrf-dt6 up", NETNS_BASE);
> +		SYS(out, "ip -n %s5 link set dev veth8 master vrf-dt6", NETNS_BASE);
> +		SYS(out, "ip -n %s5 -6 addr replace fb00::87/16 dev veth8 scope link n=
odad",
> +		    NETNS_BASE);
> +		SYS(out, "ip -n %s5 -6 addr add fb00::6/128 dev vrf-dt6 nodad", NETNS_=
BASE);
> +		SYS(out,
> +		    "ip -n %s5 -6 route add fd00::3 table 118 encap seg6local action E=
nd.BPF endpoint obj %s sec end_dt6 dev veth8",
> +		    NETNS_BASE, BPF_FILE);
> +	}

[ ... ]

> diff --git a/tools/testing/selftests/bpf/progs/test_lwt_seg6local.c b/too=
ls/testing/selftests/bpf/progs/test_lwt_seg6local.c
> index fed66f36adb6c..c550154e9d71d 100644
> --- a/tools/testing/selftests/bpf/progs/test_lwt_seg6local.c
> +++ b/tools/testing/selftests/bpf/progs/test_lwt_seg6local.c
> @@ -425,4 +425,16 @@ int __inspect_t(struct __sk_buff *skb)
>  	return BPF_REDIRECT;
>  }
> =20
> +SEC("end_dt6")
> +int __end_dt6(struct __sk_buff *skb)
> +{
> +	int table =3D 118;
> +
> +	if (bpf_lwt_seg6_action(skb, SEG6_LOCAL_ACTION_END_DT6,
> +				&table, sizeof(table)))
> +		return BPF_DROP;
> +
> +	return BPF_REDIRECT;
> +}
> +
>  char __license[] SEC("license") =3D "GPL";

[Severity: Low]
Does end_dt6_local exercise seg6_reset_ip6cb() or the
bpf_prog_run_save_cb() ordering from commit "seg6: fix IPv6 receive
state after BPF End.DT6 decapsulation"?

In this test, the outer packet has only an IPv6 header and SRH, and the
fd00::3 route enters seg6local directly without ipv6_rthdr_rcv().  When
seg6_reset_ip6cb() runs, IP6CB(skb) already has iif, nhoff =3D 6, and
IP6SKB_L3SLAVE with all other fields zero, so the reset is a no-op.

Because __end_dt6() does not access skb->cb, prog->cb_access stays
false and __bpf_prog_run_save_cb() skips saving and restoring skb->cb.

As a result, end_dt6_local only tests skb_set_transport_header();
reverting seg6_reset_ip6cb() or moving it before bpf_prog_run_save_cb()
returns would still pass.  Adding an outer Hop-by-Hop header and an
skb->cb access in __end_dt6() would cover both parts of the fix.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222190943.1624=
35-1-leegun25@proton.me?part=3D2
