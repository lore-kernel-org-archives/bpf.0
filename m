Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797290500;
	b=ykfQaXGxIUwLs//ahiHs4u2AKz12JCPLbvBPOumyVrzz/sHRglKzIj/SA9FTuE8QWPQ+
	 /HfXb6txSflPSTb03867/UzaioquZ/SuA+WPjrFzDCo4l78lqycM+nmH1RxRdMbyxf2A+
	 EksjMJr8IfVj9XWnI32wYSDkUo1ycXMZ2ZbzVXMFfQ3tcGY/OkGVTOOTsCbEjInuzgDE2
	 sI50XUUB8XXdTUWv7s22UoRljsPdcjLjhwjmSyqB9GEf84Q0I/j9aiDTbWOSDb/RLf1Ld
	 pMQ2RZ13LrI1knT/TCSJrHtaTfW3NCb+gcu7Y8bl27zg/1VRJJa7Wb/f1EsNrXP053A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797290500;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=jhYeLN+i1NWEGr1L4MzBfSnZUMO+MqG300qBflpC0LI=;
	b=GAmy+Z3/nuhJy9U9jcPVqcT6uPJnaUpXv4x9W1J8/EPfP6xxym33f6bmK1lxGbNvk4Bz
	 Lx5sfz4dU1Yokoxo9n2bBIbA23/nH9gUbwql3t176fBpJuH0in6TRTg7inlVb5uaSrmtD
	 FInUxt4nZfDkTXv0gsf4PPG2chVuFAeTt+Dk5O4zfyhbarqJITglFS3R54I4pup8uKNCN
	 HAsoLkgOg1JGcgPggRYZDu8MKo+JUuaV4q0r3Sf3472Eby63y67QvlEGdIpQfKcf6AIpU
	 VMdJ8l8YTB2vX/ysG/inMkLdjM6jPg3PW//fcirSZ+TxfMC7l3FjCfvDeUJiN9v3e4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="SfzRCFV/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49B25606A31D;
	Mon, 14 Dec 2026 23:21:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SfzRCFV/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBC611F00936;
	Mon, 14 Dec 2026 23:21:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797290499;
	bh=jhYeLN+i1NWEGr1L4MzBfSnZUMO+MqG300qBflpC0LI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=SfzRCFV/lRw2UCzsgfMM33BOB4Dag8a/GrmM/MdVnB6kG/I5VvuQDnCFgQYlnwGvF
	 Ifvf3wh6ljFCNlvy/T7SI/LfeTsAUwVlDIowt1GLZhXKhXrhXV/QURmKbUP+WIYoqw
	 2UXchyaC/SvNuWxzGDs2+ot5C7hwl1mgGqAcml8R62Nd7kBOcXQvvHLhMwCSNKn7Lv
	 5ogE3MdTkL5I8Z3JvNlxHSLJF8G3WDn+Oe4E4UzSsE6uP9gQIgtiKobY26D7MA/Hye
	 Vkvz/z/NlwJaGzM6KJnsjfl7pJcE15eZf6O7E0KWCDzd6XGhLENe/bLz5eNqeLV467
	 fMr0zefqHWLzQ==
Subject: Re: [PATCH net-next v4 09/13] selftests: net: tx_extra_headroom: test
 a push at TC egress
From: netdev-bot+sashiko@kernel.org
To: tianyi@cloudflare.com
Cc: netdev@vger.kernel.org, kuba@kernel.org, pabeni@redhat.com,
 edumazet@kernel.org, willemb@google.com, davem@davemloft.net,
 horms@kernel.org, dkeogh@amazon.com, hawk@kernel.org, daniel@iogearbox.net,
 dwmw2@infradead.org, dtatulea@nvidia.com, noren@nvidia.com,
 alasdair@mcwilliam.dev, willemdebruijn.kernel@gmail.com,
 maciej.fijalkowski@intel.com, sdf@fomichev.me, magnus.karlsson@intel.com,
 dsahern@kernel.org, idosch@nvidia.com, ast@kernel.org,
 john.fastabend@gmail.com, donald.hunter@gmail.com, andrew+netdev@lunn.ch,
 corbet@lwn.net, skhan@linuxfoundation.org, shuah@kernel.org,
 rdunlap@infradead.org, leitao@debian.org, ast@fiberby.net,
 danieller@nvidia.com, kuniyu@google.com, bpf@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 kernel-team@cloudflare.com, nh-open-source@amazon.com,
 stephen@networkplumber.org, gustavoars@kernel.org, one-d-wide@protonmail.com,
 ameryhung@gmail.com, andrii@kernel.org, aroulin@nvidia.com,
 anilkaushikwireless@gmail.com, demosthenes.ra@gmail.com, eddyz87@gmail.com,
 emil@etsalapatis.com, hangbin.liu@linux.dev, ihor.solodrai@linux.dev,
 jiayuan.chen@linux.dev, jolsa@kernel.org, joe@dama.to, memxor@gmail.com,
 lirongqing@baidu.com, louis.scalbert@6wind.com, mkl@pengutronix.de,
 martin.lau@linux.dev, mkarsten@uwaterloo.ca, mattbobrowski@google.com,
 michael.bommarito@gmail.com, razor@blackwall.org, runyu.xiao@seu.edu.cn,
 song@kernel.org, linux@leemhuis.info, wang.zhan@smartx.com,
 yonghong.song@linux.dev, n0ps1edzz@gmail.com, bigeasy@linutronix.de,
 jlayton@kernel.org, tianyi.gao@linux.dev
Date: Mon, 14 Dec 2026 23:21:35 +0000
Message-ID: <179729049528.3136.4670996369631559972@kernel.org>
In-Reply-To: <dd3737a673e88a8fa0a6bb6aa48193825165d36e.1796916434.git.tianyi@cloudflare.com>
References: <dd3737a673e88a8fa0a6bb6aa48193825165d36e.1796916434.git.tianyi@cloudflare.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] No test in the series covers the tcx bpf_link paths that the
  commit "bpf, tcx: Set tx_extra_headroom from a decl tag on egress…

--

selftests: net: tx_extra_headroom: test a push at TC egress

This adds test cases for the "tx_extra_headroom:<bytes>" decl tag on tcx
egress programs. New BPF programs push 20 or 102 bytes after the MAC
header with bpf_skb_adjust_room() and record whether skb->head was
reallocated. The Python cases check the untagged and tagged pushes,
detach, XDP on the peer, two tagged programs, and the 512 byte limit.

> diff --git a/tools/testing/selftests/net/tx_extra_headroom.py b/tools/testing/selftests/net/tx_extra_headroom.py
> index b8e7304bf9332..3974cea5ee6fe 100755
> --- a/tools/testing/selftests/net/tx_extra_headroom.py
> +++ b/tools/testing/selftests/net/tx_extra_headroom.py

[ ... ]

> +def test_push_detach() -> None:
> +    """Check that detaching the tagged program clears tx_extra_headroom."""
> +    with NetNS() as send_ns, NetNS() as peer_ns, NetNSEnter(str(send_ns)):
> +        _setup_veth(peer_ns)
> +        map_id = _load_progs()
> +        _attach_tcx("veth0", "egress", "record")
> +        _attach_tcx("veth0", "egress", "push_tagged")
> +        _send_udp4()
> +        ksft_eq(_read_bss(map_id)["tx_extra_headroom"], PUSH_LEN)
> +        # Without a program argument, bpftool detaches the last program.
> +        bpftool("net detach tcx_egress dev veth0")

[Severity: Low]
Every new case attaches through _attach_tcx(), which runs:

    bpftool(f"net attach tcx_{direction} pinned {PIN_DIR}/{prog} dev {dev}")

This detach also goes through bpftool. In bpftool these calls become
do_attach_tcx()->bpf_prog_attach() and do_detach_tcx()->bpf_prog_detach().
That means the only callers of tcx_set_tx_extra_headroom() in
kernel/bpf/tcx.c that get exercised are tcx_prog_attach() and
tcx_prog_detach().

The other three callers are on the bpf_link side:

    tcx_link_prog_attach()
    tcx_link_release()
    tcx_link_update()

As far as I can tell, nothing in the series runs any of them. The
selftests/bpf patch only adds verifier load tests in
verifier_tx_extra_headroom.c and attaches nothing. The later patches use
the same bpftool helpers.

tcx_link_release() runs when the link fd is closed or the owning process
exits. If the base were recomputed wrongly there, the tag's headroom
would stay in dev->tx_extra_headroom, and no test would catch it.

Could the link paths get coverage too?

The notes below the cut say:

  Replacing a program with BPF_F_REPLACE or BPF_LINK_UPDATE is not
  tested, because bpftool cannot do either.

They don't mention that link attach and link release are also untested.
test_progs can already create, update and release tcx links with libbpf,
for example prog_tests/tc_links.c using bpf_program__attach_tcx(). Would
a small test there cover all three link paths?

> +        _send_udp4()
> +        ksft_eq(_read_bss(map_id)["tx_extra_headroom"], 0)

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796916434.git.tianyi%40cloudflare.com
