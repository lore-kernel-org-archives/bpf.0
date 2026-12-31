Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798689186;
	b=yWtTh/1FJeL4dfoEBIPEpTJEaxXCkjl4V1vjCEQwvOHeID632y5I3XDit4i+cVU9Onpf
	 PoO/u16hkTem6tBMa6XEdja1YEwIMA6yc3Hkj8BSYsc6IGeWkhCoMXwcIWGQe5QiPya1T
	 2YiQDDP/EEbycNmokbujQg+6Fv9eg4YElJqEsmja5M9VJm29jlHALQv/NPH/DogyjX0Iz
	 oHi4KOBko4O06iMOaE47caYAhwDnAz0zto+icLZX4nNg38PhAt8D5RNCKYDoKXH1yibwY
	 E8VgOGAhZ88FcLjj1+u4mTIxrTG/QG/09yESjrOe3kh7mb6nXJ9HFNQqRMiGEI9fBlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798689186;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=EM5hzMKSK+i6NKJeDSpWE6M1o6uVm7G9B8aR+OffRvc=;
	b=Yt+GfJ4gjKUeW6GmOAjIQaptwV3FfC3g9X7UEOVC1ypWYeUfoCM6VCdci8wegeit6LU9
	 dMWwCzYzk7Ijd+JavUcSkh5ZDAMuq52AFMaK2xurFKRScOR6RTAb2ciSKunlHAjU8JGss
	 fjkZbsFZl/F40W438oO5Ynu7wI8sSbCAsrr+Oh5L242WC+BEIjMEvTe2OnNEj55FURG6L
	 dUp/qvZgBsBeT0DMnCkQ0E3EKXiLt5c2WaCqMknbuMkrMSrXr/z/Wxl2Vh8avnMKXIkvD
	 xSPDGM4d++Rl2uZJFmAcj8q7nBaeQFlLsUU9+bLxWRdYlpaEbaD9zsPDhKNwbK5fymQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=ed+LltOb;
	arc=none smtp.remote-ip=185.70.43.22
Received: from mail-4322.protonmail.ch (mail-4322.protonmail.ch [185.70.43.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DA72606A31F;
	Thu, 31 Dec 2026 03:53:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DA72606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=ed+LltOb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798689182; x=1798948382;
	bh=EM5hzMKSK+i6NKJeDSpWE6M1o6uVm7G9B8aR+OffRvc=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=ed+LltObBvQLFIvKi/aqXlx8Z5Pt/x9bCThVB+eSOCeXIrr3HQuHOIZrgKSMtlzz1
	 QvT5Edu6pXTfYmKwfUxw0YeSu71cR4GCcykztLPgsLF5Wlh9YgOuc5n5L4lC6sHIxc
	 wIkc84pOtQIMN6FtSXGo8zU1ZM6FbKaW+RL9mXaXDDnfCUI+faXUn7UT3nOk9F+RMI
	 Owhpsruzs7JUNpSGNT33MvWEhTGrBJEq9ZYweNSn/BtTEutiR1ymOK2yZQgRGgGbZ3
	 sZRfrz398wPHS4e98D3pdOpAG5CSh4xpukORjPjPF4d3PNmAaM2koeI//kEVYnA4hO
	 pw0SLIWk+MPiQ==
Date: Thu, 31 Dec 2026 03:52:58 +0000
To: netdev@vger.kernel.org
From: Lee Keon-Hyeong <leegun25@proton.me>
Cc: bpf@vger.kernel.org, Andrea Mayer <andrea.mayer@uniroma2.it>, "David S.Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, Stefano Salsano <stefano.salsano@uniroma2.it>, Hangbin Liu <hangbin.liu@linux.dev>
Subject: [PATCH net v4 0/3] seg6: fix End.DT6 decapsulation in End.BPF
Message-ID: <20261231125250.989844-0-leegun25@proton.me>
Feedback-ID: 167971190:user:proton
X-Pm-Message-ID: 8efaf08e92c29401eb6c821baec59164c283accb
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

Fix stale IP6CB fields and an incorrect transport header offset
after End.DT6 decapsulation in End.BPF. Add two local-delivery
selftests.

The userspace test builds with glibc and musl 1.2.6.

Changes in v4:
- Limit the TCP GSO description to inner IPv6 packets without
  extension headers.
- Use Closes for the report.
- Disable DAD on veth addresses.
- Fix the include order for musl.
- Fix the multi-line comment style.

v3: https://lore.kernel.org/netdev/20261228163024.2263747-0-leegun25@proton=
.me/

Lee Keon-Hyeong (3):
  seg6: reset IP6CB after End.BPF decapsulation
  seg6: fix transport header after End.BPF decapsulation
  selftests/bpf: test End.DT6 decapsulation in End.BPF

 include/net/seg6_local.h                      |   1 +
 net/core/filter.c                             |   3 +-
 net/ipv6/seg6_local.c                         |  25 ++-
 .../selftests/bpf/prog_tests/lwt_seg6local.c  | 191 ++++++++++++++++--
 .../selftests/bpf/progs/test_lwt_seg6local.c  |  25 +++
 5 files changed, 218 insertions(+), 27 deletions(-)


base-commit: 38541e1876059ae879107224d2e9e86d11bb7504
--=20
2.56.1


