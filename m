Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713824;
	b=gj+M+L5S57fXt6Khgs008hDvarXSpkeSvXN0fTpQ3umlnJ9/7Hra8dB0jEHiLmlxPDJS
	 GVE6JtIL2Q3f+8QJR9CoWMjpwLCIHhRkd21jfSHgttFYXSSawR9PqKmCmUacJ3cFOXqYz
	 6hSjpElFGQEFcT1yyE4+a49at7Qf9YwwieD/+LM7VxUKigvGz9+pQXMuUSHK/h6XGxmwo
	 qKRRzqh25XXh025iIYg0GFFQZt+hHCgJ70w5cWv9s7p8TmYwTu4SoBM53+3KF4FqbGxXI
	 AQXVq+bWYUewJ21IJ8xnuXW5+9F2870WEvXXv2gWjZkb8bm7Eb21520ypozSwP6LeJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713824;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=im2TmBk3mJ0ZnZaowBVb/gzZAXhDRmnt8jA78Ni+IxI=;
	b=gJq7KB1qQHO57Xe9fp2zRbBmmWwbzHg5GLhgIGmDnrfS8TtHQWpcvfhc5SwrZsGbhEJZ
	 5rQ6BET95exJbP4BZNK3V79wK6ZdbMMi45N8Rt02NhL2HiySqFv7iH9wx/hc76EcfGkpw
	 shRuMuF5BN+rxoWUq076GZMd2JdV3e5ItF2M4FRp8JbT5vgqVrYDSpJvosEkHOk5ctVDy
	 qSG2QdMpoq+8oGl0Vz68oWH16DF5fDX29YDVYyrkRuVRfcODsxtgfMcat0ae9YjQKYc8g
	 IGOpl9QiBfH/JGWXBQyN4gaAMGmocgDJWA6Btw2vB6eBvGXC398ChDuAdKDK5jlo4bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MXRSMuZd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1845606A685;
	Thu, 31 Dec 2026 10:43:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MXRSMuZd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F6271F00936;
	Thu, 31 Dec 2026 10:43:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798713823;
	bh=im2TmBk3mJ0ZnZaowBVb/gzZAXhDRmnt8jA78Ni+IxI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=MXRSMuZdWkXgqVmWEGuAVRuRj5eoPFv2586PKAFIhglcoL4hacDczzU5P+QnUP2Ga
	 dECsNtm1GxUjlx0SFnV6dKLys+REqo6v6EMM8+kx+A9vjCZgL9N38sj5uDv5is0aI6
	 d8V1ruiua4ZCeQQeNUFVovUcsdX/o7rBmjFVs/Xfr5m7Mj9LUzW7Pizs4f+TRSKN1T
	 ukciptUHd4w6HlQ5E6yhmGw2CT17erQIJFQgeIFcS5AQCbHDQqA3ESfElMeDW46s5o
	 XE+rimovJbzmjI1f1Onyo4XggkwJAMFWOUx2Vxn8ZDjA3nFlEaTMXpSKC9qVmdHVph
	 CLliMNVtigRMg==
Subject:
 Re: [PATCH net 2/4] selftests: net: udpgro: do not attach an XDP program
From: netdev-bot+sashiko@kernel.org
To: valentin@devling.xyz
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me,
 makita.toshiaki@lab.ntt.co.jp, toshiaki.makita1@gmail.com, lorenzo@kernel.org,
 tianyi@cloudflare.com, vladimir.oltean@nxp.com, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, shuah@kernel.org, linux-kselftest@vger.kernel.org
Date: Thu, 31 Dec 2026 10:43:41 +0000
Message-ID: <179871382184.2435140.926432096527393434@kernel.org>
In-Reply-To: <20261228224107.3297441-3-valentin@devling.xyz>
References: <20261228224107.3297441-3-valentin@devling.xyz>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 (3) · Low: 1 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] udpgro_bench.sh is the third udpgro script that attaches
  lib/xdp_dummy.bpf.o to veth1, and this patch neither converts it nor…
- [Low] The commit message does not say that this patch restores lost
  test coverage.

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but neither
  udpgro_frglist.sh nor the "UDP GRO fwd perf" benchmark in…
- [Medium] This problem wasn't introduced by this patch, but the "UDP GRO
  fwd perf" benchmark in udpgro_fwd.sh can still run without aggregation…
- [Medium] This problem wasn't introduced by this patch, but
  udpgro_frglist.sh can exit 0 when the receiver got no packets or…
- [Low] This problem wasn't introduced by this patch, but
  udpgro_frglist.sh uses IPv6 addresses that do not meet the checksum-…

--

selftests: net: udpgro: do not attach an XDP program

This commit stops attaching the dummy XDP program in udpgro_frglist.sh and
udpgro_fwd.sh. It turns off the sender's segmentation offload with ethtool
instead, and enables GRO explicitly in the frag-list test and in the
"UDP GRO fwd perf" benchmark.

> Since commit d7db7775ea2e ("net: veth: do not manipulate GRO when using
> XDP"), the program only turns off the sender's segmentation offload. Use
> ethtool for that, and turn GRO on where the scripts need it.

[Severity: Low]
This isn't a bug in the code, but could the message say that this patch
restores lost test coverage?

Since d7db7775ea2e, udpgro_frglist.sh and the "UDP GRO fwd perf" benchmark in
udpgro_fwd.sh have been running with GRO off. Commit ba5a6476e386 ("selftests:
net: veth: test the ability to independently manipulate GRO and XDP") added
explicit generic-receive-offload lines to the other GRO cases in
udpgro_fwd.sh, but did not touch these two.

Is it also accurate that the program "only turns off the sender's segmentation
offload"? An attached program makes veth receive through NAPI as well, as the
comment in veth_xmit() describes:

	/* The napi pointer is available when an XDP program is
	 * attached or when GRO is enabled
	 * Don't bother with napi/GRO if the skb can't be aggregated
	 */
	use_napi = rcu_access_pointer(rq->napi) &&
		   veth_skb_is_eligible_for_gro(dev, rcv, skb);

The "UDP fwd perf" baseline runs before GRO is enabled, so it now takes the
__netif_rx() path and its numbers are not comparable with earlier runs.

Could the message mention the lost coverage and the changed baseline, and
carry a Fixes: tag if the scripts should be repaired in stable trees?

> diff --git a/tools/testing/selftests/net/udpgro_frglist.sh b/tools/testing/selftests/net/udpgro_frglist.sh
> index 9a2cfec1153ec..c2e1c46517224 100755
> --- a/tools/testing/selftests/net/udpgro_frglist.sh
> +++ b/tools/testing/selftests/net/udpgro_frglist.sh

[ ... ]

> @@ -37,10 +35,10 @@ run_one() {
>  	ip -netns "${PEER_NS}" addr add dev veth1 192.168.1.1/24
>  	ip -netns "${PEER_NS}" addr add dev veth1 2001:db8::1/64 nodad
>  	ip -netns "${PEER_NS}" link set dev veth1 up
> -	ip netns exec "${PEER_NS}" ethtool -K veth1 rx-gro-list on
> +	ip netns exec "${PEER_NS}" ethtool -K veth1 gro on rx-gro-list on
> +	ethtool -K veth0 tso off tx-udp-segmentation off

[Severity: Medium]
Should udpgro_bench.sh get the same conversion? Its run_one() still attaches
the program, and nothing in that script turns GRO on:

	ip -n "${PEER_NS}" link set veth1 xdp object ${BPF_FILE} section xdp

veth_disable_gro() clears NETIF_F_GRO when the link is created, and since
d7db7775ea2e attaching XDP no longer sets it. This case in run_udp() then runs
with device GRO off, because -G only sets the UDP_GRO socket option:

	echo "udp gso and gro - over veth touching data"
	run_in_netns ${args} -S 0 rx -G

The attached program also turns off the sender's segmentation offload, so the
datagrams are segmented before veth and never merged again.

Could the script use gro on for veth1 and tso off tx-udp-segmentation off for
veth0, as done here? If it is left out on purpose, could the commit message
say why?

>  
>  
> -	ip -n "${PEER_NS}" link set veth1 xdp object ${BPF_FILE} section xdp
>  	tc -n "${PEER_NS}" qdisc add dev veth1 clsact
>  	tc -n "${PEER_NS}" filter add dev veth1 ingress prio 4 protocol ipv6 bpf object-file nat6to4.bpf.o section schedcls/ingress6/nat_6  direct-action

[Severity: Low]
This isn't a bug introduced by this patch, and the commit message mentions it,
but could udpgro_frglist.sh use addresses that meet the checksum-neutrality
requirement of this program?

sched_cls_ingress6_nat_6_prog() in nat6to4.bpf.c rewrites
2001:db8::2 -> 2001:db8::1 to 192.168.1.2 -> 192.168.1.1 and leaves the
TCP/UDP checksum alone:

	// Note that there is no L4 checksum update: we are relying on the checksum neutrality
	// of the ipv6 address chosen by netd's ClatdController.

The folded address sums differ: 0x5b75 for the IPv6 pair and 0x8354 for the
IPv4 pair.

With the current setup the packets arrive as CHECKSUM_PARTIAL, so the mismatch
is not visible. If the checksum is already complete before the translation,
for example with tx-checksumming off on veth0, wouldn't it be wrong afterwards
and the packet be dropped?

>  	tc -n "${PEER_NS}" filter add dev veth1 egress prio 4 protocol ip bpf object-file nat6to4.bpf.o section schedcls/egress4/snat4 direct-action

[Severity: Medium]
This is a pre-existing issue, but can udpgro_frglist.sh, or the
"UDP GRO fwd perf" benchmark in udpgro_fwd.sh, detect that GRO merged nothing?

In udpgro_frglist.sh, run_udp() places -S before the rx separator, so it goes
to the sender only:

	run_in_netns ${args} -S 0 rx -4 -G

The receiver gets no expected GSO size (-S), packet length (-l) or packet
count (-n). do_flush_udp() in udpgso_bench_rx.c then uses plain recv() and
does not look at the GSO size.

In udpgro_fwd.sh, run_bench() checks only the two exit codes, while run_test()
compares packet counters:

	if [ ${rets} -ne 0 ] || [ ${retc} -ne 0 ]; then

Both ran with GRO off after d7db7775ea2e without reporting it. Wouldn't they
still pass if the newly added gro on had no effect?

> @@ -84,11 +82,6 @@ run_all() {
>  	run_udp "${ipv6_args}"
>  }

[Severity: Medium]
[ ... ]

[Severity: Medium]
This is a pre-existing issue, but can udpgro_frglist.sh exit 0 when the
receiver got no packets or failed its data check?

run_one() starts the receiver in the background and never waits for it, so the
result is the exit status of the sender:

	ip netns exec "${PEER_NS}" ./udpgso_bench_rx ${rx_args} -r &

	wait_local_port_listen "${PEER_NS}" 8000 udp
	./udpgso_bench_tx ${tx_args}

The status of the tc filter commands in run_one() is not checked either.

run_udp() and run_all() do not accumulate statuses, so only the last
run_in_netns call decides the exit code of the script.

Could run_one() collect the receiver's status, and the callers keep any
earlier failure?

[ ... ]

> diff --git a/tools/testing/selftests/net/udpgro_fwd.sh b/tools/testing/selftests/net/udpgro_fwd.sh
> index 9b722c1e4b0fe..bdd8ab24b1e72 100755
> --- a/tools/testing/selftests/net/udpgro_fwd.sh
> +++ b/tools/testing/selftests/net/udpgro_fwd.sh

[ ... ]

> @@ -270,6 +269,7 @@ for family in 4 6; do
>  
>  	create_ns
>  	run_bench "UDP fwd perf" $BM_NET$DST
> +	ip netns exec $NS_DST ethtool -K veth$DST generic-receive-offload on
>  	ip netns exec $NS_DST ethtool -K veth$DST rx-udp-gro-forwarding on
>  	run_bench "UDP GRO fwd perf" $BM_NET$DST

[Severity: Medium]
This isn't a bug introduced by this patch, but can the "UDP GRO fwd perf"
benchmark still run without aggregation after GRO is turned on here?

If a UDP encapsulation socket (for example VXLAN) is active on the machine, in
any network namespace, udp4_gro_receive() and udp6_gro_receive() look up the
destination socket:

	if (static_branch_unlikely(&udp_encap_needed_key))
		sk = udp4_gro_lookup_skb(skb, uh->source, uh->dest);

The benchmark sends directly to $BM_NET$DST, so the lookup finds
udpgso_bench_rx, which run_bench() starts without -G. udp_gro_receive() then
does not use NETIF_F_GRO_UDP_FWD, because that needs !sk:

	if ((!sk && (skb->dev->features & NETIF_F_GRO_UDP_FWD)) ||
	    (sk && udp_test_bit(GRO_ENABLED, sk)) || NAPI_GRO_CB(skb)->is_flist)
		return call_gro_receive(udp_gro_receive_segment, head, skb);

The "GRO fwd" functional test avoids this with DNAT to a separate address
("use NAT to circumvent GRO FWD check"). Could the benchmark do the same?

>  	cleanup

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228224107.3297441-1-valentin%40devling.xyz
