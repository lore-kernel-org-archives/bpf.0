Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798443047;
	b=dWruffVjXtk9Qpki90LEewdVYF1k08GKekpzZhUlOqIDo9fSgxPV/IB/InI4TuCIHBbm
	 lUSSTFxrskLnmZ5xNoyVOSWD/xlL8ZxZuxkQOLqC5NGyXNJaeJWlm5a4kyp9Ok3dGGscx
	 s7buMdHZ69vhzIjOI8nwDK2BFYP4dzs8mSBkme4xQm/IzLjkvljKt3Vx7X8d6/WyyRnAm
	 Kp0j2k5g6LrCchL8Afj5xFQW0qgjXJDhbz+8GH7j4ew5CzgpWC+vMU6Niomasy7LYa243
	 To2tsYs7N3KoCNXHSp0RyDm/nohNwdvtsH543s/mR7eVExrocfQpyotTTGrDgrg+t1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798443047;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=qd+I8ee3s0NjPajyWZS9Vwdj+We9+ZhJo8x6b5FZW+k=;
	b=v61yjD6pTSI9PVZ+YfaOw/SMdSZDaxCgDDmPK1xbVA5gs8gD/yg19YMgCCyuoLokQWob
	 lx700OuvZWpG8/lm//OITXHnIPYLsdZfQh00McSSJotH8twziZQW1AGEnmdW2m5JRB/Yk
	 yy3b0kWoiJl7Z5SjNgW+rBzk/LVBXTk0EUxXoZNdRtfKfpmX3ckUenhiaoQgRgXT8fEJu
	 1K1Q5eZ4QuEbJWPpEPMp6EbhitLpZ4ReCMG4zC3M4S/dS+Xi2f7fE60msfPYGTpTdKRNn
	 /g/QAMn4Ps8n2eLhstvIfID6nwazZcXs2jLQgPRXbykhCb3RNE58FbpLAl/jPXxeQAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Loan0rxq;
	arc=none smtp.remote-ip=109.224.244.121
Received: from mail-244121.protonmail.ch (mail-244121.protonmail.ch [109.224.244.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC12F606A31F;
	Mon, 28 Dec 2026 07:30:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC12F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Loan0rxq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798443043; x=1798702243;
	bh=qd+I8ee3s0NjPajyWZS9Vwdj+We9+ZhJo8x6b5FZW+k=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=Loan0rxqOBYOumNclp+yorQBl4JrvYneUg1JBb70bHkbHCGJMAsWZ5kHJ0CjGOlIR
	 V2r0nrDT07pNpUT8w/P8IYVXO5XIq9tt33bCcMsD2Zpmttl9CDmnBzxmd92A8sDt42
	 JLhKZVX7KGFYVQPUwTHIZUjRp6dxS6iOh3AAKa/o5Ryadfvm/JwUaSDmC3CSOxk1Dx
	 jR9f2LKv80FHZ7HaykgKJbOXbiu97gVgrCo4xqOe18W3zpYmhJt2UP+OqwS3FuWOa6
	 VGgaIE5QG7pR6eFfM9a/fWR85nWWYMy9xn79AkQAOwUaLr4HzaTagOjRhxr18APMkW
	 sw6t7OiP554Tw==
Date: Mon, 28 Dec 2026 07:30:37 +0000
To: netdev@vger.kernel.org
From: Lee Keon-Hyeong <leegun25@proton.me>
Cc: bpf@vger.kernel.org, Andrea Mayer <andrea.mayer@uniroma2.it>, "David S.Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, Stefano Salsano <stefano.salsano@uniroma2.it>, Hangbin Liu <hangbin.liu@linux.dev>
Subject: [PATCH net v3 0/3] seg6: fix End.DT6 decapsulation in End.BPF
Message-ID: <20261228163024.2263747-0-leegun25@proton.me>
Feedback-ID: 167971190:user:proton
X-Pm-Message-ID: 579f778e6b22ee85e50bd4fead0cdb750353acff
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

Fix two issues in the End.DT6 BPF action: stale IP6CB fields
and an incorrect transport header offset.

Split the fixes as suggested by Andrea Mayer. The UDP and
raw-socket subtests verify the transport header and IP6CB
fixes independently.

Tested in QEMU on net/main (38541e187605). Each local-delivery
subtest passes only with its corresponding fix applied.
The forwarding subtest passes in all configurations.

Changes in v3:
- Split the IP6CB and transport header fixes.
- Clarify the failure paths and the deferred IP6CB reset.
- Extend the selftest to cover both fixes independently.
- Rebase onto net/main (38541e187605).

v2: https://lore.kernel.org/netdev/20261222190943.162435-1-leegun25@proton.=
me/

Lee Keon-Hyeong (3):
  seg6: reset IP6CB after End.BPF decapsulation
  seg6: fix transport header after End.BPF decapsulation
  selftests/bpf: test End.DT6 decapsulation in End.BPF

 include/net/seg6_local.h                      |   1 +
 net/core/filter.c                             |   3 +-
 net/ipv6/seg6_local.c                         |  25 ++-
 .../selftests/bpf/prog_tests/lwt_seg6local.c  | 186 ++++++++++++++++--
 .../selftests/bpf/progs/test_lwt_seg6local.c  |  25 +++
 5 files changed, 215 insertions(+), 25 deletions(-)


base-commit: 38541e1876059ae879107224d2e9e86d11bb7504
--=20
2.56.1


