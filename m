Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812335;
	b=aGkE3VpTcD3n5T/sYV2UMvHfDOxEjc887riLFJqXgiUSuDS/lepZ46iedhv9RRe8py36
	 NHVriUcGY9yebox8f9QcqAZld5Wm/zoAQK4Ss3+2Fg6NqPVIW1Y1JTe7HSQn9aXjIZNMF
	 CHTHXHDlb9Qp6EN5vbK9OTNHoHDnF7qC2U76ZXQmH2lrXIBu0nC2J+ntKWv6NdHTxYFJ1
	 vBo55DtH2o456P/jcHpM5B5x8cusphfTC8g0M0q34DN5FJuk0yGblCCdj4iPQCn7pckTl
	 9n/xV75ZZmaP6m2Ddx7Nd4LGX+gO6BIhkNNMxvHYTNb2wIddygUMijrU/vxiXiTYAeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812335;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oOoixRKX9W9JF17RCUKhm5zp2/CrrFkgnqdyvaoKEiQ=;
	b=L06m6Zs1hi0wHMbDhh8IfrQgfPc4j+1nkx7lPlZ3XYXJV58oPTl2KxvcdmMzh+M7g+lW
	 pmLzDM726kQg7WvB/EOr9ixaGpcWHZ85+IhkANhJW5ny0be3QeYUs6dqmmMl14RYv46WG
	 vOZ8Q0bqypiF85B0NBiz+lKao2UlP8VJte6JosUNXWSANE4Wey6MnYsQ+dbz5lnZ5BWnP
	 rqbU60F2Vg7FMei6D/mlmlja06JjnlRjRcUGfGMMmZlnxytlbPH06/pfU2x2AIBAdfH1G
	 0XU1hbim9mW+dCYVX0NRNr9A/bnLs6Y8KJ5M0QRdfhYYcRmTSZm3Ln6wrqXfs3ABBFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=pumputis.org;
	spf=pass smtp.mailfrom=pumputis.org;
	dkim=pass header.d=pumputis.org header.i=@pumputis.org header.a=rsa-sha256 header.s=fm1 header.b=JwCsK0oW;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=AOPH6luK;
	arc=none smtp.remote-ip=202.12.124.151
Received: from fout-b8-smtp.messagingengine.com (fout-b8-smtp.messagingengine.com [202.12.124.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 647A7606A31D
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 10:32:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 647A7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pumputis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pumputis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pumputis.org header.i=@pumputis.org header.a=rsa-sha256 header.s=fm1 header.b=JwCsK0oW;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=AOPH6luK
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfout.stl.internal (Postfix) with ESMTP id 5C9691D000E3
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 05:32:13 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-10.internal (MEProxy); Wed, 09 Dec 2026 05:32:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pumputis.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm1; t=1796812333; x=1796898733; bh=oOoixRKX9W9JF17RCUKhm
	5zp2/CrrFkgnqdyvaoKEiQ=; b=JwCsK0oWUtiFF8A8HvYPwFAoHotVhIHYNxnZT
	hVnCHJWbGjd70i0KqRUZMTa42IsAraBNlDkCx64qiuxk3U5kgVlgwOTe9OKD1NTp
	hlc5k8HjQmQ/Pk8awElX1YHu18qZD5JdU0Fd1lCl69uPvvPHY02ck46ayR7nnmNY
	Ce+Vx9itmDYKf6ZKGEzlaL14w2AU6OU8y3r6ZzQwloCPtw4IdDM0idKuncPYD+au
	z9uG7Sn4pjJqyK8WqtdVNxwtd2EV1UMEqGPQjV38a9jjfmiz/UWaEBgpnQRiuRD+
	0h07xQsWFOrx8RGJ41WWrxE0yhNt9A6b9w3MLTQRy/WrrLXrg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796812333; x=1796898733; bh=oOoixRKX9W9JF17RCUKhm5zp2/CrrFkgnqd
	yvaoKEiQ=; b=AOPH6luKgtuh30AWDpRj1rOrejoGeOrQw1uIolJwF3RAH8vnZD5
	Ud95o6X7IaFA5JQCLHIwvY9p4Ovii3HOV49uc/8E1NO7aI7NeXJENo06Mm+d5t7Y
	SEnehmpZ87Ct+Ff2VL1p330raYRj3F6GF2XLmH1xWKOHEUUnOCtr4udKK01+jyZH
	B5fIcje2ylv7svP2UJdw+SygK8Y6RixGKUsQm2qVpkHop3NEvskeP3p0rx941cAE
	LgeBVEdLYztnPl/7Q56eewoczfVU8WwrdTCxMc1og9+Dnu22uqAJUfRrCgyz1fCy
	a2kXHFbz+hBY4bFtl1UOzW/6fifNV1FP6Eg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pumputis.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796812333; d=pumputis.org;
	mf=PG1hcnR5bmFzQHB1bXB1dGlzLm9yZz4=;
	rt=PGJwZkB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:v59uvT7yFydxsGB94I6F3S7FgwI+GqVs8RE7qCbhLjG/kkH
	t3bcKuEOxCf2Nia/9yTETCcGea3zOk7oKjlMmlWz+I3mfu5ap3djrkTHPNIk6gNK
	vesbqWxxXF1dVQw23mIqq/Yyas3aNmOPmpgswR07GKAiz+A4Rs5S2meXiRQs7PSK
	gdSyGFz8xbe9KGEeNmoLuvsqy7n4PHHsf6GXE2ZxoInlEEgi2BqrQqmAxL4NmI0X
	UnME7ygwUYXU1LO+fM/d3MLjNXoLwD2yx1qUcxAwoMPY4GAOrkng5z4RTZpgTXTp
	FqjYOilXKW8NOzq+9JSKOhzbd2ENdvw51rvEhiQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:lRQk6AunFRnwiTmo4a6ot8o0saopzuuZ4TBP9HLWBXM=:ZxSnAdoSwJXAIlJ7iwY2IFvbeVTfHrLgtBypUZlOc9U=;
X-ME-Sender: <xms:LC4Za2wgCCSF1HcS6_CLqGDvy0zdpA5bzJa6qEnk6LmUfIXXdT1oYQ>
    <xme:LC4Za-FAWO2aN0OeWHj6l_JS0Nuxc500m3rMLzmVMDhOTosZON0jrHnwQEVXm-iS9
    ldcSFxJLYa8zICs3meJaEX7U_IkWn8msrBtTEboOsjc5yUbk-k8_urY>
X-ME-Received: <xmr:LC4Zazv_mg4ChC5qM3afkl5r3t_0UzprnoXXT0AXn4Mdkiuc_k4oh36yT5FbgpCNoo1QfDkYQJM>
X-ME-Proxy-Cause: dmFkZTGs3nJgMt+jfmzuL556HYjLK/RyuX9cJdtwixMe0IH60O55Go0ZZUl5Wwjdiz6tRR
    cL9c/O6vte6NzlsKnMl8G6nFiKYoMyoJRGcgCxcStg8BCnDZrwkVxm4uMH16095WpMcxRt
    KFlLJId2nwR70FzXPCKQgKf5OFW6wKNb0pNPbviZ98rzdskfPUh5usr86CNeY4mtL5nzfC
    fpArBpV1kKY9icprOVZR+i7u/m5snEglqcjpYwIuyHwGHMeZkrsiuL/9dAhThHGflOhhHn
    QjoTyTP+U9TLBo+8bJegOu0WykD3vnh4ytfT640lx2zLxHvjUWJ/Fg9zW2C2AqDDEZ57NM
    GxmogIviAXEiTFdqPL+yV6zme4lEDs4atodkgB9ApS9jHx15OcjuX6yPNOFAj2Hrv8wyD1
    ZzN3BvLN1buZOJwNWYr3sd8oxjZaB/sR0phcjt+hsGjxOe1eHsZjD0t4d8WyTLDNTzEK8b
    JazQp2oaJQpVh5cBUHLEJmqPevmj2QbUkSvtKS+moQvCJ0TF8g5JptZH7rqjq5ik9j3kWp
    tzFFAecSldCz3noc/EG05yu+/9uJA9Ygkn4eSzEiG9Hc6Yliz2yVILn16eETuWezOOjioG
    MQb0Gz9bUSMYdvqB8TNE3CGcje3QdZDZt8pyxGB6OLcDAmGRq0TTEVeV3RlQ
X-ME-Proxy: <xmx:LC4Za2DrXyBBIbqNaGACI0t8f3V7mc5h-UXjks89XE4VICm5_wsntg>
    <xmx:LC4Za2AOWnlI9g7ASiLfi1OdlekeqvQzxFD6Jw7DZYUYaaTa5vjX4g>
    <xmx:LC4Za4owwT_kRXNhGknZrsZClUp80vGmK4i_bGpFom0OLZk7EknNSg>
    <xmx:LC4Za5G0ruv1MRYfYXPVBXBFyujM0pMmGO8mrA8Xi3qwLyzzkX0pvQ>
    <xmx:LS4Za13JcMpeKGMQ01zW5aaYQTsFUUW5fqb8DZFUb5UaztvqIbAfSfIP>
Feedback-ID: i1781490e:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 05:32:10 -0500 (EST)
From: Martynas Pumputis <martynas@pumputis.org>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	martin.lau@linux.dev,
	eddyz87@gmail.com,
	song@kernel.org,
	yonghong.song@linux.dev,
	john.fastabend@gmail.com,
	memxor@gmail.com,
	jolsa@kernel.org,
	Martynas Pumputis <martynas@pumputis.org>
Subject: [PATCH bpf-next 0/4] bpf: Allow syscall progs to find and open BPF programs
Date: Wed,  9 Dec 2026 11:31:29 +0100
Message-ID: <20261209103133.599935-1-martynas@pumputis.org>
X-Mailer: git-send-email 2.56.0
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

A signed loader that runs as a syscall program cannot pick its
fentry/fexit targets itself - it can neither enumerate programs nor open
one by ID.

The use case is pwru [1] under shirudo [2], which runs pwru's tracing as
a signed loader on the target. To follow skbs through BPF programs as
well, e.g. a Cilium datapath, the loader has to find the programs that
handle skbs and load pwru's fentry against each of their functions. That
needs an iterator over programs and an fd for attach_prog_fd.

Patch 1 allows BPF_PROG_GET_FD_BY_ID through bpf_sys_bpf(). Patch 3 adds
an open-coded iterator over programs, bpf_iter_bpf_prog_{new,next,destroy}(),
for syscall programs only.

[1] https://github.com/cilium/pwru
[2] https://github.com/shirudo-dev/shirudo

Martynas Pumputis (4):
  bpf: Allow BPF_PROG_GET_FD_BY_ID from syscall progs
  selftests/bpf: Test BPF_PROG_GET_FD_BY_ID from a syscall prog
  bpf: Add open-coded iterator over BPF progs
  selftests/bpf: Test the BPF program iterator

 kernel/bpf/prog_iter.c                        |  94 ++++++++++++++-
 kernel/bpf/syscall.c                          |   1 +
 .../testing/selftests/bpf/bpf_experimental.h  |   5 +
 .../testing/selftests/bpf/prog_tests/iters.c  |  82 +++++++++++++
 .../selftests/bpf/prog_tests/syscall.c        |  44 +++++++
 .../selftests/bpf/progs/iters_bpf_prog.c      | 109 ++++++++++++++++++
 .../bpf/progs/iters_bpf_prog_failure.c        |  82 +++++++++++++
 tools/testing/selftests/bpf/progs/syscall.c   |  16 +++
 8 files changed, 432 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/bpf/progs/iters_bpf_prog.c
 create mode 100644 tools/testing/selftests/bpf/progs/iters_bpf_prog_failure.c

-- 
2.43.0

