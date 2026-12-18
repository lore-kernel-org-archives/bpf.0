Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797633889;
	b=Bnhv8WGGBvvjNmQ2btV7jaCqkYbwvxuAJWkNeq/9UlzLo9/8KtGJP3zeGF3AqhacZavV
	 fabPQvM3SHiIzngQwjsY5lDmcY8tk/dZalb9Yfusgj8WaRWzAdfWoZL1j4GQsbIV6RNQo
	 0sB/ueKmVAOzYCMA8n0il0fje9u7W6zweh4dEZMaum+fb83COPte7vEVqY4GZktmhyhX4
	 MncHPG1gYwneBNAPUvcrrpHbVXaOL527pvKLvUrXa2t3aBxTpfMilOOPHiV/iPPIA8zDW
	 kL1JAJSF9o0ZO/0BunQ/AOMuXzU5QPxfijiweN48s9n7HuLBY7veMt3L6Ki9SCiz2yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797633889;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GY0w0L7PUkC25lw05wzK0Bd4CIpVCY40wO8NnAKXwps=;
	b=Bcyvk3x6XF2Wy86Sz2wjKcLGsnYo/70OosEamug5M+TY/8HV3YoaanpsdDCRNBYZcUIR
	 n2FD+eQJU5Dy/pJy26OGDDnu1E3oY9/ilPUS4vEtb+33w8dRjIaonWORn9xImiYw00pH7
	 9oKir/WUdTPOw2sMRnMf+LgAB0ptuCwuwUqh8MLLLZcHWPQmia2ZLdgWOYm9Y2wEe2bH7
	 1PtXmGQOMnXPZTzeiz6uDrh1WUAGSMOxJcKxtDqqjx+oVBSlyAcXYCoVTN1RIaIvIzIo1
	 3TePQwaEcko0z6akBUtB/piGPNSbgqrHSiRP7JjnXHNynyA9iX/WXox/TTfsW2RnvPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ApqhdEH/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 862A8606A333
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 22:44:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ApqhdEH/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E5A71F000DD;
	Fri, 18 Dec 2026 22:44:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797633889;
	bh=GY0w0L7PUkC25lw05wzK0Bd4CIpVCY40wO8NnAKXwps=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ApqhdEH/5EcGU3N5mh03DozIZE/SYOvKjjp6BxnBTVJMFOOiJl0eXG8qc91s6kML/
	 4I2M8OxKdcEXBGqexM00AQLsycIYozboxzTBffN6JX6NbzWsxHPHk1bn5eAkTUNpjL
	 8IYt2/n4lGMrLnY0anqdGDZ/VCOuxWjd6rLr9qatXu68wtNUK+EYBGWmQLp/wy1o3A
	 2HHOIVGvY+dE1SEdoDFkF/3KljLMCE/4x6aOOMGo3HHK8miqEH/5RjEc4OhZsZ8lMP
	 aOAmrSuTInBfmGZDopLHRbvH+azax0JhwbR/YYIjf+BWfJy3Ll3wLlcIg717+G/zX0
	 5no6ofO4/bmmw==
Message-ID: <sashiko-outbox-278743@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 2/2] selftests: net: veth: test that TCP skbs
 go through the peer's NAPI
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tianyi Gao" <tianyi@cloudflare.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261217224415.51884-3-tianyi@cloudflare.com>
References: <20261217224415.51884-1-tianyi@cloudflare.com>
 <20261217224415.51884-3-tianyi@cloudflare.com>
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
Date: Fri, 18 Dec 2026 22:44:48 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] selftests/net: unchecked sysfs write enabling threaded NAPI in
  veth.sh
- [Low] selftests/net: fixed sleep startup race in chk_tcp_napi() in
  veth.sh
--

commit 8e186a925ad373b0b13d5b19f6c41666a7c9dae1
Author: Tianyi Gao <tianyi@cloudflare.com>

selftests: net: veth: test that TCP skbs go through the peer's NAPI

This commit adds a veth selftest verifying that TCP skbs sent with TSO
enabled pass through the peer's NAPI rather than the backlog, both with
and without threaded NAPI enabled.

> diff --git a/tools/testing/selftests/net/veth.sh b/tools/testing/selftest=
s/net/veth.sh
> index a7aa1a677916a..2f981463d7a7d 100755
> --- a/tools/testing/selftests/net/veth.sh
> +++ b/tools/testing/selftests/net/veth.sh
> @@ -300,6 +300,50 @@ chk_gro() {
[ ... ]
> +chk_tcp_napi() (
> +	napi=3D`__napi_skbs`
> +	tx=3D`__tx_skbs`
> +
> +	printf "%-60s" "$1"
> +	ip netns exec $NS_DST ./udpgso_bench_rx -4 -t &
> +	spid=3D$!
> +	sleep 0.1
> +
> +	ip netns exec $NS_SRC ./udpgso_bench_tx -4 -t -s 13000 -M 100 \
> +		-D $BM_NET_V4$DST >/dev/null

[Severity: Low]
Can this fixed 0.1s sleep race with udpgso_bench_rx startup?  In
udpgso_bench_tx.c, main() calls connect() once without retry and exits
on ECONNREFUSED, so if the listener takes over 100 ms to reach LISTEN
state on a loaded host or debug kernel, the test fails spuriously.

Using wait_local_port_listen from tools/testing/selftests/net/lib.sh
would avoid the fixed delay.

[ ... ]

> @@ -507,6 +551,16 @@ else
[ ... ]
> +chk_tcp_napi "tcp with tso on - skbs through napi" || ret=3D1
> +ip netns exec $NS_DST sh -c "echo 1 > /sys/class/net/veth$DST/threaded"
> +chk_tcp_napi "        - skbs through threaded napi" || ret=3D1

[Severity: Low]
Should this check the exit status of the write to
/sys/class/net/veth$DST/threaded?  veth.sh does not run with set -e, so
if modify_napi_threaded() fails (for example with -EOPNOTSUPP), the
threaded NAPI subtest silently passes while running softirq NAPI.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217224415.5188=
4-1-tianyi@cloudflare.com?part=3D2
