Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727644;
	b=xG0OzdkOi8BK2IE5GEOLOlxfcocXl64QB2r5eTfhwWofeCbN0L1cLUvZktOoA95IM6fK
	 8BHlnk6t1zPUELw97cHOEI5rYAh41M/42d+bXSIBQCO6OTyB4/KVm2umI22osFBxj5MPc
	 JnABI+uCdhPcP+HwPO0eDb4Bp/n1Ub3+q4SNM0ASvDS9WSe1veOcidOd1q9BwUAjdXJpE
	 wK68nhGWG/cUsBc5T1b7oC6f26cVPoy3I6J1Dna6XrZ/5/eBAFRTOprn3ValQLm8JGLWL
	 aEsmGqnGWwl8KILye80v+4GIuasHjD8Sl44siZq4JttLOOhiK89wAHTrqhO8DuRrdSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727644;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=cxhgta5a+wjuiaizWChEfQIUfhz5wzbKFYk87P6LCIQ=;
	b=SMtxQPZ4yWXUmptw5t8DgmeLDlixpRDySv2G6T8konW4IEVSH+8AEG1l/EE1IoX7P12f
	 bobpxRt6zx6hDU5f5JmwuXxkUlHbklV0e4UjkU9Kre4QtinZ7ax/LSHURaNNhuQWca6e2
	 ZDthOSO+wWrjzS7jEmTZqznOo+sZH9DaqxTYy4t3NND4qyjfY9d/HffjuXGbGPLWAFJkX
	 zwNDZYrzjI1JH6CXPlB8BVPYuPrJ84Z7NWA81d6RrHwaH2JWukbUD6QhigvXsZXfXPHUZ
	 iuQOUHIsZXgS48l4r/NVTy8MBTaRYHerRC0TOgGUimIIXX7NliMnX8yhGxQ4UCc3k7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UTTIMK9H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C6D8606A32F;
	Sun, 20 Dec 2026 00:47:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UTTIMK9H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A85441F000DD;
	Sun, 20 Dec 2026 00:47:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727643;
	bh=cxhgta5a+wjuiaizWChEfQIUfhz5wzbKFYk87P6LCIQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=UTTIMK9H9lnJW5gUGNG0xHVm4CSxjKZioR5Os200H1j+HUfL1Y6BNNF90JzXEMLha
	 BIC8usfx1h47KX6s5P5nFxT5QcG10BL095YRP/XFZJVRDUNbTZmOLwq8aM8SA5x6wz
	 XdedgfFmpJVVxeD9Sp1qLu1/Cg9gsuHibbSzqwk1BDCBp9otaccBfrA1yWow5XP/D9
	 y+LifbJywPh0I5S645u4SvyscDqhwRwzEAE8kOWCdz8ZMzOe1SV18Ts0+RrcsO/85d
	 ED3Gobff8TyH0vhXIMmFbW4ScJIa5uPl4q21LwF5w4Cbr8yM1LYodTizw0hO4Q+ZZq
	 P+x2M74dR8LWA==
Subject: Re: [PATCH net-next 2/2] selftests: net: veth: test that TCP skbs go
 through the peer's NAPI
From: netdev-bot+sashiko@kernel.org
To: tianyi@cloudflare.com
Cc: netdev@vger.kernel.org, kuba@kernel.org, pabeni@redhat.com,
 edumazet@kernel.org, willemb@google.com, davem@davemloft.net,
 andrew+netdev@lunn.ch, horms@kernel.org, shuah@kernel.org, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, bryon@fryer.io, linux-kselftest@vger.kernel.org,
 bpf@vger.kernel.org, kernel-team@cloudflare.com, tianyi.gao@linux.dev
Date: Sun, 20 Dec 2026 00:47:22 +0000
Message-ID: <179772764219.3147.1002266232702989792@kernel.org>
In-Reply-To: <20261217224415.51884-3-tianyi@cloudflare.com>
References: <20261217224415.51884-3-tianyi@cloudflare.com>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] chk_tcp_napi() in tools/testing/selftests/net/veth.sh starts
  the TCP receiver in the background (`ip netns exec $NS_DST…
- [Low] The second subtest in tools/testing/selftests/net/veth.sh (line
  561) is named "skbs through threaded napi", but the script never…

--

selftests: net: veth: test that TCP skbs go through the peer's NAPI

This adds a veth.sh subtest that sends TCP from a veth with TSO on to a
peer with GRO on. It then compares the peer's per-queue NAPI counters with
the sender's tx packets to check that every skb went through the peer's
NAPI. The check runs twice, once without and once with threaded NAPI on
the peer.

> diff --git a/tools/testing/selftests/net/veth.sh b/tools/testing/selftests/net/veth.sh
> index a7aa1a677916a..2f981463d7a7d 100755
> --- a/tools/testing/selftests/net/veth.sh
> +++ b/tools/testing/selftests/net/veth.sh

[ ... ]

> +chk_tcp_napi() (
> +	napi=`__napi_skbs`
> +	tx=`__tx_skbs`
> +
> +	printf "%-60s" "$1"
> +	ip netns exec $NS_DST ./udpgso_bench_rx -4 -t &
> +	spid=$!
> +	sleep 0.1
> +
> +	ip netns exec $NS_SRC ./udpgso_bench_tx -4 -t -s 13000 -M 100 \
> +		-D $BM_NET_V4$DST >/dev/null
> +	retc=$?
> +	[ ${retc} -ne 0 ] && kill $spid

[Severity: Medium]
Can the client try to connect before the server is listening? The only
thing ordering udpgso_bench_rx's listen() before the client's connect() is
the fixed sleep 0.1.

udpgso_bench_tx connects only once and does not retry when -t is used:

tools/testing/selftests/net/udpgso_bench_tx.c:main() {
    ...
	if (cfg_connected &&
	    connect(fd, (void *)&cfg_dst_addr, cfg_alen))
		error(1, errno, "connect");
    ...
}

On a loaded CI host, a nested VM or a debug/KASAN kernel, the receiver may
still be entering the netns or calling socket()/bind()/listen() after
100ms. In that case connect() fails with ECONNREFUSED and the subtest
reports "fail client exit code 1, server ...". That failure is unrelated
to veth NAPI.

Other tests that use udpgso_bench_rx -t wait for the socket instead. For
example, double_udp_encap.sh does:

	wait_local_port_listen "$NS_DST" 8000 tcp

Could veth.sh source lib.sh and use wait_local_port_listen here?

> +	wait $spid
> +	rets=$?
> +	if [ ${rets} -ne 0 ] || [ ${retc} -ne 0 ]; then
> +		echo " fail client exit code $retc, server $rets"
> +		return 1
> +	fi

[ ... ]

> @@ -507,6 +551,16 @@ else
>  fi
>  cleanup
>  
> +create_ns
> +ip netns exec $NS_SRC sysctl -qw net.ipv6.conf.veth$SRC.disable_ipv6=1
> +ip netns exec $NS_DST sysctl -qw net.ipv6.conf.veth$DST.disable_ipv6=1
> +ip netns exec $NS_DST ethtool -K veth$DST gro on
> +ip netns exec $NS_SRC ping -qc 1 $BM_NET_V4$DST >/dev/null
> +chk_tcp_napi "tcp with tso on - skbs through napi" || ret=1
> +ip netns exec $NS_DST sh -c "echo 1 > /sys/class/net/veth$DST/threaded"
> +chk_tcp_napi "        - skbs through threaded napi" || ret=1

[Severity: Low]
Is threaded NAPI actually enabled when the second chk_tcp_napi runs? The
exit status of the sysfs write is ignored, and
/sys/class/net/veth$DST/threaded is never read back.

The kernel can reject the write in threaded_store()->modify_napi_threaded():

net/core/net-sysfs.c:modify_napi_threaded() {
    ...
	if (list_empty(&dev->napi_list))
		return -EOPNOTSUPP;
    ...
}

It can also return -EOPNOTSUPP for a NAPI_STATE_PERCPU NAPI, and it passes
on errors from netif_set_threaded(), such as a failed kthread creation.

chk_tcp_napi() only compares the rx_queue_N_xdp_packets counters with the
veth$SRC tx packets. Those counters look the same with or without threaded
NAPI. If the enable fails, the second run tests non-threaded NAPI again and
still prints "ok".

In that case this part of the commit message would not hold:

  Every skb goes through the peer's NAPI, with and without threaded NAPI
  on the peer.

Could the script check the result of the write, or read the knob back (or
query the netdev napi-get threaded attribute), and fail or skip if it is
not 1?

> +cleanup
> +

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217224415.51884-1-tianyi%40cloudflare.com
