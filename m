Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798689205;
	b=q1p9KvoBuEBGl77ABcZnBTjkT0XAOFYliGuVnms7VAhomkTvlaJS5PtaX7X0XjjPiqgr
	 OgPRtZ99F4U7vgS3BqYCMlFgDzsqlmCENKun3OdO8UU6FdbrbmC1C5a3kKmSOrIwUNyH3
	 5vQ4wScvekItNpAJKRaKp/oO1A66qPUEed9UMEqKO/gvgON8Q1SJ38dmpgjGGDV/bgSlV
	 cuM2LW0wqhaxHFEZoCN2MSoV8HTt+p7JjCEVTF9SwlGqCY+gOYR/Fe8KsLXYUcAnsbGUW
	 ejy1wXjhaoK1j4koGIzCYP4Vrob6gJyet0zsmasYGrlSd2OmSWzASihV/o1Ic1Kkv9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798689205;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=qIuYypn1IxrNoNs6UU18fKFYZpX0Wr9hPMgo/XlxMLE=;
	b=lcykLvlxmrjDEMv1/V4Jz7+iK3Be0O++I/NYJ47c0vYOaEZyXh58JQyOnaNyV8f1xZzp
	 ZZKhj5JCpaWBup2SNFtmkz8xsM035DdqeQ0j3gdR2bcZzEgKV27HDnvzsg7ecyx2p1o6g
	 rwUrwm+CsAfha3FDvDHHeCPXOo+n/hcBKupaA64tKMTa0uDH/eHpGDfzC5Jh22Ga/giqd
	 AZV4Ot1bkEd2T6MygWx6WdMdFbzWls+AHtDXq7b+5pa3zVWa6QpERgmAswAKfC3UcO6t7
	 8r+3lbuhmOPNehXW9d0wC1emCwFvx0heNG/pQI0xzmPENYAW2Zh3QKyUCQI2aFUIVlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=xDerI2xS;
	arc=none smtp.remote-ip=109.224.244.16
Received: from mail-24416.protonmail.ch (mail-24416.protonmail.ch [109.224.244.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A655606A683;
	Thu, 31 Dec 2026 03:53:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A655606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=xDerI2xS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798689202; x=1798948402;
	bh=qIuYypn1IxrNoNs6UU18fKFYZpX0Wr9hPMgo/XlxMLE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=xDerI2xSeIl9ktE4oYvPeHx8lTqKbHgrDyXmyV2dAvt+wxz3Z5Y6z1z2qJcOG4cd+
	 TNGsxkKZ4bdUrTIO8VCec8HlgL71J+1CYIRBjBPiabcr9VLhaaNA/aDLAwnkoOeGCa
	 L5MjRLmstsGEjZgBoqmJdPs6q7+VZAX3wG0JInOYDvhCV0q/+2yuVQKO9pOIWZGRzw
	 ptduGGawkumdBe/g7uZJzKjCOhr0IyDqyCSBON53xiTQGDSJGI4u0kA8U3G4PlGgu/
	 ZdAQ3Kbj+TPE/Jc86MMWFsBVA9aMPMTusOunTZU6JxDCPCiQpfE/VxWpVAKWPX+0bV
	 ZDWLb7SuaU5ww==
Date: Thu, 31 Dec 2026 03:53:17 +0000
To: netdev@vger.kernel.org
From: Lee Keon-Hyeong <leegun25@proton.me>
Cc: bpf@vger.kernel.org, Andrea Mayer <andrea.mayer@uniroma2.it>, "David S.Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, Stefano Salsano <stefano.salsano@uniroma2.it>, Hangbin Liu <hangbin.liu@linux.dev>
Subject: [PATCH net v4 2/3] seg6: fix transport header after End.BPF decapsulation
Message-ID: <20261231125250.989844-2-leegun25@proton.me>
In-Reply-To: <20261231125250.989844-0-leegun25@proton.me>
References: <20261231125250.989844-0-leegun25@proton.me>
Feedback-ID: 167971190:user:proton
X-Pm-Message-ID: ab46484fb47cbb1de3bc004b13aaa0f49dff04d4
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

End.DT6 in bpf_lwt_seg6_action() leaves the transport header
pointing at the inner IPv6 header. Locally delivered UDP packets
can be dropped because the IPv6 header is treated as a UDP header.

Andrea Mayer also noted SKB_BAD_GSO drops on forwarded TCP GSO
packets.

Set the transport header just after the inner IPv6 base header,
as in the native End.DT6 path. For TCP GSO, this sets the correct
offset only when the inner IPv6 packet has no extension headers.

Sashiko pointed out the UDP receive problem during review of
the IP6CB fix. Reproduced on net/main (38541e187605) without
kernel modifications or fault injection.

The end_dt6_local subtest fails with only the IP6CB fix applied
and passes with this patch.

Fixes: 486cdf21583e ("bpf: add End.DT6 action to bpf_lwt_seg6_action helper=
")
Closes: https://lore.kernel.org/r/179789762672.3133.8399021972368326013@ker=
nel.org
Signed-off-by: Lee Keon-Hyeong <leegun25@proton.me>
---
Changes in v4:
- Clarify the TCP GSO case.
- Use Closes for the report.

 net/core/filter.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/core/filter.c b/net/core/filter.c
index 77019262a21..d226b753a92 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -7131,7 +7131,7 @@ BPF_CALL_4(bpf_lwt_seg6_action, struct sk_buff *, skb=
,
 =09=09__skb_pull(skb, hdroff);
 =09=09skb_postpull_rcsum(skb, skb_network_header(skb), hdroff);
 =09=09skb_reset_network_header(skb);
-=09=09skb_reset_transport_header(skb);
+=09=09skb_set_transport_header(skb, sizeof(struct ipv6hdr));
 =09=09skb->encapsulation =3D 0;
 =09=09srh_state->reset_ip6cb =3D true;
=20
--=20
2.56.1


