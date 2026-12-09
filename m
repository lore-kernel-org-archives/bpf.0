Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796788066;
	b=MpOjMgUJwKIbNdIoF7rlGN916rZeEf3AvhX0tYuX+7Pq83Po0uxp0KL+an15aRDq1ck3
	 3xEMrO081FxPe079ON+QU0ktWnSJxiIhJlnbjd5uVA6s0uswWxhTfT/z5/KLm5uVbl566
	 rpbApMzRIx47cmiPVgabGzP+rb3RkMqWQfGefTeGH23xhRxLi2GOsx2oofnVkQ5jVHb6V
	 AB/H67njD/Jd+Ln9+Pd1H+tn6JN+DHEEqByPbOlFBs/ayHMg5DXhQYUDXkLYmvWlbvRPr
	 bdxazN2YqfFSiXHcfT1C/AoVskyijWxxJs+Xy6XDPfZPjTjjOp9Rys/tzJWbTj+WvMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796788066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=O1Ch9SSfte2giuoxGt6xZeRH9EkOIr14nQfQoA8Yve4=;
	b=tyxmOJuvCA6SRDV3AVlPLkWgOjxJc+uZw8QrFhLh9qRT5D3N25EE0N4PaCpkrGYMCmDz
	 IsHZupAwQ+q2MbaANF0JVjGBt3eoxCdifekOArIlVsj3/lrI1kDVElV6R294osiDm565j
	 uIZsmR1Owiqrhjn7RYiUVklT2imH4CxdHVErBPtA6SIP2u76mMMSU05gCWiLHe8zspriQ
	 pOnMThknMTOLe6YoccSkjRNxpNnoRWXPf7KWBYk+E0oHtjrEG4aLRPsfMi7m6fH+DKHg4
	 cYzdyQtX5+gf9LUbAVERFbYy3H/OohBJ1wXN7rn/7v5J57z3VnJNDuAiCC0PsAip7Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LwvbzozV;
	arc=none smtp.remote-ip=209.85.222.198
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE12B606A320
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 03:47:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE12B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LwvbzozV
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949b0d322fbso45137985a.3
        for <bpf@vger.kernel.org>; Tue, 08 Dec 2026 19:47:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796788065; x=1797392865; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=O1Ch9SSfte2giuoxGt6xZeRH9EkOIr14nQfQoA8Yve4=;
        b=LwvbzozVpOTvWpWNsDcgpoX9zbPqcZHCvzh4plyIAMkY0Gu01yTbhxVvi7s8CElXiK
         LilevwesNQ9mbDie7IxXjgLtl1Lz4o4+ZAqMWEqNGFRo5d+i/Op80OEbZOMdMxkzfwst
         /lcqmiZNb0cQnEVzIPbzDv4RyEOjEfVYo9ZPVGikvN6TY95A3WDM7qtNVemzrihYdqIe
         sN2G0Sb+CdrVikzq0Izm9tEIBIpXfKV3xOubHaRWGQ2NuHGooqvJayCzCQWcsQrhmPIl
         cZSPrZPujzs7CNlxyIppXoYOsWGuOAEMuYapN2LBWXVzjQCsauF6KZwKhTPj156sf7U5
         zfaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796788065; x=1797392865;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O1Ch9SSfte2giuoxGt6xZeRH9EkOIr14nQfQoA8Yve4=;
        b=o3yoaw4/Q5KS2k2vhnTzv81CFiWRQKBIt3UbcXDBI0ev+4YOxsV3efWydEaXlkgCed
         9b1SIDTapGPMK9tNLIPY7t+bbBTVQXlKHLSVT/b3E/bRljyhKOETYQqKk4uIVbgE5z+h
         GGJMyhxXO/wyImF16BZzpfKyeOnH7lXRsGeOZBwTu0JQk5AHttyrE2pxI6TfhhLVjuIy
         Ctu9RIMswNCqZlJz5TCZpB8dv29U3s89HFVztXMnyz3r4Ntc6tl2WEQroiqLkUeoGht0
         K1E+cBpMgYasgcRP7eXB5hR3Cgjrs0leSQivrdJEpMCmRMfTODEVIkfS2G3Z8w2KqEST
         1oXg==
X-Forwarded-Encrypted: i=1; AL+hErHTefnj1Sx1Ip6roYIPoEfAkQ/beP5G6/5nr+Dvtfpll+j9qCr4k5yHWJBhoxzN5EfzY7I=@vger.kernel.org
X-Gm-Message-State: APuU4Z8NUMfdfejTNpDMwJVgqTjvrwjWERlQDkRZBqinBHDhrbPBEEoL
	y4PGMC2VI1f2uHwZRbzr8/B+MY1ZusT0B/yEHXVlThO2nr/zrxqqQChHeE+dPK5+6XH7UsDl1wM
	XQm3XFm9e0w==
X-Received: from qknvq9.prod.google.com ([2002:a05:620a:5589:b0:945:c8a5:4543])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:280c:b0:94a:7665:6eac
 with SMTP id af79cd13be357-94ac2e889edmr291587785a.52.1796788064726; Tue, 08
 Dec 2026 19:47:44 -0800 (PST)
Date: Tue, 08 Dec 2026 22:47:44 -0500
In-Reply-To: <20261130125658.20292-1-chia-yu.chang@nokia-bell-labs.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130125658.20292-1-chia-yu.chang@nokia-bell-labs.com>
Message-ID: <willemb.b3adf29f006d@google.com>
Subject: Re: [PATCH net-next v5 0/4] TCP Prague preparation series
From: Willem de Bruijn <willemb@google.com>
To: chia-yu.chang@nokia-bell-labs.com, emil@etsalapatis.com, 
	martin.lau@kernel.org, ast@kernel.org, kafai.wan@linux.dev, 
	bpf@vger.kernel.org, willemb@google.com, horms@kernel.org, 
	linux-kernel@vger.kernel.org, kuba@kernel.org, netdev@vger.kernel.org, 
	pabeni@redhat.com, davem@davemloft.net, edumazet@kernel.org, 
	kuniyu@google.com, ij@kernel.org, ncardwell@google.com, koen0607@gmail.com, 
	g.white@cablelabs.com, ingemar.s.johansson@ericsson.com, 
	mirja.kuehlewind@ericsson.com, cheshire@apple.com, rs.ietf@gmx.at, 
	Jason_Livingood@comcast.com, vidhi_goel@apple.com, Mike_Rudolph@comcast.com, 
	Jeff_Howe@comcast.com, srichard@netapp.com
Cc: Chia-Yu Chang <chia-yu.chang@nokia-bell-labs.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

chia-yu.chang@ wrote:
> From: Chia-Yu Chang <chia-yu.chang@nokia-bell-labs.com>
>=20
> Hello,
>=20
> Please find v5 of the TCP Prague preparation series. TCP Prague will
> be submitted as a follow-up series.
>=20
> This series includes:
> (1) Export CE information in rate_sample through acked_sacked_ce;
> (2) Rename the ECN transmit helper to better reflect its behavior;
> (3) Add TCP_ECN_SEND_ECT_1 to allow congestion control modules to select
>     ECT(1) after ECN negotiation;
> (4) Add an MSS ceiling callback to allow congestion control modules to
>     limit tp->mss_cache.
>=20
> Changes since v4:
> - Rebased onto the latest net-next tree
> - Clarified acked_sacked_ce semantics for AccECN and RFC3168 ECN
> - Added detailed documentation for ECN transmit helpers
> - Clear TCP_ECN_SEND_ECT_1 when switching congestion control modules
> - Move mss_ceiling() handling to tcp_sync_mss()
> - Document mss_ceiling() semantics and add reference material
> - Add BPF support for mss_ceiling()
>=20
> Please refer to the changelog in individual patches for further details.
>=20
> Best regards,
> Chia-Yu
>=20
> ---
> Chia-Yu Chang (3):
>   tcp: rename ECN transmit helper function
>   tcp: add TCP_ECN_SEND_ECT_1 flag for congestion control
>   tcp: add MSS ceiling callback for congestion control
>=20
> Ilpo J=C3=A4rvinen (1):
>   tcp: export CE count in rate_sample
>=20
>  include/net/tcp.h     | 15 ++++++++++++++
>  include/net/tcp_ecn.h | 47 +++++++++++++++++++++++++++++++++++++++----
>  net/ipv4/bpf_tcp_ca.c |  7 +++++++
>  net/ipv4/tcp_cong.c   | 16 ++++++++++++---
>  net/ipv4/tcp_input.c  | 36 +++++++++++++++------------------
>  net/ipv4/tcp_output.c | 29 +++++++++++++++++++++++++-
>  6 files changed, 122 insertions(+), 28 deletions(-)
>=20
> --=20
> 2.34.1
>=20

Please respond to the medium and higher sashiko findings


