Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797940457;
	b=L1AguqvVsY9HtNBGJFb91vJps7HajKMIvcfGWacRiNe/DZ5TWXgVClveh6CC3hw0TfJn
	 WVN6GYn5XakSuH5RKpGunjttQjtOjEVo5t6Z7Zjy9wE+SmqDZI/TigDN3PoRAxmQlhBC7
	 Z4qLm5jaCQ83C9XT0ewcD5JKQKOi1ffYo5uca5uUxoFIuOLGleh0u7CdaSAuaTm8x9gfG
	 vPPzwwj16vmGwBciM7jzQiKBqq7kr0TNnv9w+MP1cJYNc/Gcx5dimlLrF0onByefKydRo
	 jWUQEgc7wJ1iVW5nM9mC6sRN48nHgiecUnY9M5dYYvNWRzpktAPS4NDOdMpcSuVqjEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940457;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=aigEEEzw7r3sR13ptnd+XD8pSpF4K9YH83O0NNVf1qM=;
	b=rceF0AoiR/zWIRKsFn/R1UjbgKMGTsTf523lSi1fRQbb6il6pb7Mt97rnQWDpM6xYrI1
	 uHt8WeyXhXTOKHbuWDwewQ9xzQH9po+CH7bivdim4ixjjLKo7MG65FlkD2aFss4t7IphG
	 GoaYvS7xhZAAnbLeFGYaRfNAoBxPpfsGzpfFKvKSdwMJLKjV0l/fwZj8YKQYfmEG1vEvC
	 m4/7LWrz0NtJh+iOWGsQtRosBGOFkl96eXW7sVIPtve9BI/W7QrWxxRIDd1Zq0rRvdcLb
	 pDSCr57xouFXNgC7WJWnp74cEYUS2K3wuhA0O0LV7w0z5ASrXRk1vF8gL7kJJG3zg8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A8qrdQ6N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 743A9606A688;
	Tue, 22 Dec 2026 11:54:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A8qrdQ6N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4B821F000D9;
	Tue, 22 Dec 2026 11:54:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797940457;
	bh=aigEEEzw7r3sR13ptnd+XD8pSpF4K9YH83O0NNVf1qM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A8qrdQ6Npnn8/TvksETpBeSLJ2gJ6U4LKmwcovcjJH1qVc4eteIhrSG9LOxuSy0Xr
	 /i9xKFU1fU2lA4079Sf40SoqxKe+WQJBntcCZydgkd6foOKuNOxp0GL/GP2BUu8xS/
	 gKL5d92w5L1bOQMfmGkO0bv5SzMZj2rGKQahroJXVO+EgjcYqUGAdDrCIkLxxsXzmP
	 KrA0pIOASsY2feHITtSx6y05oCup9eXLbyt2SbFqhnC7glavQ2wHbffWumcYMECoVE
	 uWikLNWKfiTzMHD62jx6M4L9E/uipUn+Z6TSwpHm3h4sea3u2oUITm+gwdA43om7dn
	 VMA29B5v/9HiA==
From: Jesper Dangaard Brouer <hawk@kernel.org>
To: Simon Schippers <simon.schippers@tu-dortmund.de>
Cc: Jesper Dangaard Brouer <hawk@kernel.org>,
	j.koeppeler@tu-berlin.de,
	netdev@vger.kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	akpm@linux-foundation.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	wang.zhan@official-ui-1649037318.cn-north-1.elb.amazonaws.com.cn,
	david.laight.linux@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	bpf@vger.kernel.org,
	carges@cloudflare.com,
	mfreemon@cloudflare.com,
	toke@toke.dk,
	leitao@debian.org,
	kernel-team@cloudflare.com,
	netdev-bot+sashiko@kernel.org
Subject: Re: [PATCH net-next v10 4/4] veth: implement Byte Queue Limits (BQL) for latency reduction
Date: Tue, 22 Dec 2026 12:54:08 +0100
Message-ID: <20261222115408.1352511-1-hawk@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <f7efc333-4216-48ab-abcd-c5af0bac66fe@tu-dortmund.de>
References: <f7efc333-4216-48ab-abcd-c5af0bac66fe@tu-dortmund.de>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, 21 Dec 2026 10:27:31 +0100, Simon Schippers wrote:
> On 12/18/26 19:22, netdev-bot+sashiko@kernel.org wrote:
>> [Severity: Medium]
>> Does putting packet counts under byte_queue_limits risk making a
>> mixed-unit ABI permanent?
[...]
> Jesper, Jonas: I am considering moving veth's BQL files to a new
> sysfs packet_queue_limits directory, documented in packets and selected
> by a net_device bit. It only needs a few lines of code changes and a
> bit of documentation. Are you fine with that?

Yes, I am fine with that. Sashiko is right to point out the unit
problem, and a packet_queue_limits directory makes sense to me.

DQL (Dynamic Queue Limits), the library under BQL (Byte Queue Limits),
already counts objects, not bytes. Its goal, from the comment in
include/linux/dynamic_queue_limits.h, is "to calculate the limit as the
minimum number of objects needed to prevent starvation". BQL makes the
object a byte. So DQL can and should support a PQL (Packet Queue
Limits) variant, where the object is a packet.

We need PQL for virtual devices that have no physical bandwidth limit.
Their limit is the cost to process each packet, which depends on the
CPU speed and on CPU scheduling. Essentially, PQL finds the minimum
packet queue needed to prevent starvation, that is, to hide the
scheduling latency.

On 12/18/26 19:22, netdev-bot+sashiko@kernel.org wrote:
> Inside the kernel, try_bulk_dequeue_skb() computes
> qdisc_avail_bulklimit(txq) - skb->len and then keeps subtracting
> nskb->len. So it mixes packet units from dql_avail() with skb lengths
> in bytes. The commit message says this never dequeues more than the
> limit allows, and that holds because skb->len is at least ETH_HLEN.
> But it also suppresses bulk dequeue unless dql_avail(), counted in
> packets, exceeds the length in bytes of the first skb. That is rarely
> the case.

But sysfs is not the only place where the unit matters. Sashiko is
also right [1] that try_bulk_dequeue_skb() treats the BQL limit as
a byte count. This series must include a patch that fixes it.

try_bulk_dequeue_skb() in net/sched/sch_generic.c uses the BQL limit
to decide how many skbs to dequeue in one go:

	int bytelimit = qdisc_avail_bulklimit(txq) - skb->len;
	...
	while (bytelimit > 0) {
		...
		bytelimit -= nskb->len; /* covers GSO len */

qdisc_avail_bulklimit() returns dql_avail(), the room left under the
limit. With this series, veth counts that room in packets, but the loop
subtracts skb->len in bytes.

The loop never takes more than the limit, but only by accident.
skb->len is so large that the value soon drops to zero or below, and
the while (bytelimit > 0) check then stops the loop. Subtracting bytes
from a packet count is still wrong. Example: with room for 100 packets
and a first skb of 1514 bytes, the start value is 100 - 1514 = -1414.
The loop never runs, and the qdisc dequeues one skb at a time, while
BQL allows 100.

I added this bulk dequeue in commit 5772e9a3463b ("qdisc: bulk dequeue
support for qdiscs with TCQ_F_ONETXQUEUE"), and it assumes that the
BQL limit is in bytes. When the limit is in packets, the loop must
subtract packets. But one skb is not always one packet: a GSO skb
carries several. So the loop must subtract qdisc_pkt_segs(nskb), not
one per skb. qdisc_pkt_segs() counts the packets in an skb, as
nskb->len counts its bytes. Both cover GSO.

The net_device bit that selects packet_queue_limits can also select
the unit here. Please put the fix before the veth patch, so that no
commit in the series mixes the units.

[1] https://lore.kernel.org/all/179761815663.3147.15445759560157447104@kernel.org/

--Jesper
