Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798426237;
	b=H9+3tZd4mO2DOR71s//n0yHFZjl1JiF4W9rJ3bgoj/SmF+O+LYxiHXy6NgUoR21cwUxV
	 wcEeg/vUirWmavz0k5dkgPUZaX+vXPL8M85zSFCDAK+xWUNtwFqDewBWRMVVDOwpKgzCN
	 6q8rDkltC3hvYsZx1vCdjc+dJObFFwVBLK1gF8oo1F2uncOwbCizr7ClqN3pv3rvbTBRS
	 6SlYz5yMmXhxQKnVuzX+jIQXmCTioy7t9oh4Wzd2xO5ukvFMf9DSwjYd1ir0wEnJVf/Pm
	 oNlH9U3TQFMCkshgQ3vUr49tcOr9KrzLTn452pXLUhGoWkBXHcV4UllGg3L9S6zUjHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426237;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=14DvhdqYP2rscq/ZomGI7/CKcl9hJh5z0SZOgGqyINk=;
	b=IYL+j1EP3HIDx5uFelW3C3ePNiZ8pzEiVPyBwrICDXSWPdVWcZwT6Lgzx4dtw6UoNYMk
	 bp9EULmJxml7a8/Slffq8ej9qyof2DADw7aC5ymKt88AQqk81kKTgrQeVk5f4QgK1t/XZ
	 l29BJbUrEXKGU9QIOU59DlQGTS0SZuQgWNbbcpM6EQzEB3EpYgeOXuFIMmgTeQVuhG8Yf
	 EHTgKj/P14+hsFnvkJF58y0SQmk4aTEmy4Gmprc/fr6zva065wNrvUoCXtQcSR9alboqC
	 k8xGGBvV7c+egiddpe7pVUI2vkicHd/oN4BXMw6/0uynWmA29LRPAQfw+5ePyFbRuEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=D0Of9E5f;
	arc=none smtp.remote-ip=111.22.67.135
Received: from cmccmta2.chinamobile.com (cmccmta2.chinamobile.com [111.22.67.135])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 94DD9606A31F;
	Mon, 28 Dec 2026 02:50:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94DD9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=D0Of9E5f
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=D0Of9E5fuk8u6tSMmiES+9onAIxRxtGUIUpqpoadif4w49ChHf84pu3myMfnRvlLp2nxV5UsczcVX
	 nTU7Q/GPu87puR400F9n8LghTtndUswnzzsyngwVy/CH9hkqpINxBNO0NEdpl2P/aiRqKemPgx4mn1
	 2+iboT8/aUBqI24U=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app07-12007 (RichMail) with SMTP id 2ee76b31ce7aba7-752c0;
	Mon, 28 Dec 2026 10:50:34 +0800 (CST)
X-RM-TRANSID:2ee76b31ce7aba7-752c0
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from localhost.localdomain (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr01-12001 (RichMail) with SMTP id 2ee16b31ce73540-3f39e;
	Mon, 28 Dec 2026 10:50:34 +0800 (CST)
X-RM-TRANSID:2ee16b31ce73540-3f39e
From: lvjunyu <lvjunyu@cmss.chinamobile.com>
To: sashiko-bot@kernel.org
Cc: lvjunyu <lvjunyu@cmss.chinamobile.com>,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	ralf@mandelbit.com,
	bpf@vger.kernel.org
Subject: Re: [PATCH RFC net-next 1/5] net: update complete checksums in inet_proto_csum_replace*()
Date: Mon, 28 Dec 2026 10:48:26 +0800
Message-ID: <20261228025023.1312932-1-lvjunyu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-285861@kernel.org>
References: <20261222092050.523576-1-lvjunyu@cmss.chinamobile.com> <20261222092050.523576-2-lvjunyu@cmss.chinamobile.com> <sashiko-outbox-285861@kernel.org>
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

Thanks for the review.  All four points are correct, and v2 of this
patch changes the rule accordingly (sent as a reply to the v1 cover
letter).

1. Unscoped SKB_GSO_UDP_TUNNEL_CSUM check

Agreed.  udp_gro_complete() sets the GSO type when the outer checksum
is nonzero, and on the fraglist path tcp4_gro_complete() returns
without moving csum_start, so the inner transport checksum stays
complete and is mistaken for a seed by the test in v1.

In v2 the outer UDP checksum of a GSO tunnel counts as a seed only when
both of these hold:

  (gso_type & (SKB_GSO_UDP_TUNNEL_CSUM | SKB_GSO_PARTIAL)) ==
	  SKB_GSO_UDP_TUNNEL_CSUM
  sum < (const __sum16 *)skb_checksum_start(skb)

A field at or after csum_start is updated as a complete checksum.
The test is shared by the helpers and the callers through the new
skb_csum_is_seed().

2. SKB_GSO_PARTIAL

Agreed, and the condition above excludes it.  __skb_udp_tunnel_segment()
replaces the seed with a complete checksum and keeps both GSO types, so
the condition follows the skb state rather than any specific device path.

3. if (*sum) guard

Agreed.  The helpers now update a complete checksum unconditionally,
with the formula of the non-CHECKSUM_PARTIAL path, so a zero
intermediate result is updated by the next call of a chained update.
No per-call mangling or delta merging is needed from callers.

A zero field cannot be told apart from a disabled UDP checksum, so the
callers that may rewrite one now test for it themselves:

	if (uh->check || skb_csum_is_seed(&uh->check, skb))

This is done for openvswitch, tc act_nat, ila and the netfilter
flowtable in patch 3; nf_nat, the UDP GSO segmentation, nft_payload
and set_tp_port() already leave a zero field alone.  For TCP, GRE and
headers embedded in an ICMP error, zero is now updated as the valid
checksum value it is.

bpf_l4_csum_replace() forwards to the helpers and inherits the change:
the diff is applied to a zero field before its own
BPF_F_MARK_MANGLED_0 handling.  This is noted in the commit message.

4. References to netfilter workarounds

You are right.  They described a separate netfilter series that is not
in the tree, and which has since been withdrawn.  The references are
removed from the commit message.


