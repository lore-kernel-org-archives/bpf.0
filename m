Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260988;
	b=bMZCNFMRCtUtPod9yniogdVKXycraXk9YN7uxPPzUtrDAH4XfSs2943gvaoxPWgSpK+H
	 yEKaxXxb5CK20LZhs45BGulvnl5KKIhql1LMbFI41OumlnVyNTl0wvxzm5JntfZrzH8fV
	 ekat/WcDMdpvUJYlHxdAtCjcJ/OWgrebMzMV3OipyWBDE1h8Ey1CJgELZgLON+VkW7pc3
	 2M5hz5u2BfUW7K2J8yF7+DBQIC1qHGDZxYmPyk+twxTrpDdsrwGUkTFNh31pT7mNW13Iu
	 P8AGbHTknwsJW2KNvDjRBDqiaGRMFQwr/0uEJQehdT1qyO33bfbHgk/kczQYctzmYDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260988;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=0KpK5EgBvk6j/OxLiuilNbQZcpVEc0exZo2A2GFaBoc=;
	b=jpQmAi6Uq6ymlDh8zC6dlTT2rEvHxW/Y3/MUiyAldrwDJV/mf+FHQafpM6UAmzVz3+qD
	 9T9ODQyaqLz06vgDzOchgA17Q+tzT2+4GG1nl1eOrfxXZIpbH7hUSOdln489VPITiVmQt
	 xDa5oQR3WwbKJEG0OZ9CFiVBatTzxyNL8+6NMmXwWbOZAVaRS7ny0aFpMALTM8RbUN6or
	 XgRO5Nh/vo5a2ofej2AVuTV385bVUvbjsOsvfBnIPTLKsARfyQd1josCRGjv8oDs/saRp
	 2jbQsNZfskGHOLr2xHG07sMFUBq9j/LCq4SCHYrIxN8fVDFMMcRfhHPHILPShqoAFhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=KfV4CyX8;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Rqj7Orha;
	arc=none smtp.remote-ip=103.168.172.137
Received: from flow-a2-smtp.messagingengine.com (flow-a2-smtp.messagingengine.com [103.168.172.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC7CF606A31D
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 15:09:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC7CF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=KfV4CyX8;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Rqj7Orha
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.phl.internal (Postfix) with ESMTP id 1139313802C9
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 10:09:47 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Mon, 14 Dec 2026 10:09:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1797260986; x=1797264586; bh=0K
	pK5EgBvk6j/OxLiuilNbQZcpVEc0exZo2A2GFaBoc=; b=KfV4CyX8qcbdZ8BpaA
	mwEEfgNPVAt0MMLmk5Tcc/m9GAEA3LotIbtwuiUV+TOmnac6hG/SK/DV9AgWUSHY
	qis048tBE9nHBwSzvVVsMbunYtnJ1hR1w7WmexWw/wG9x5oEM/3CYQXaZNIZ66ld
	QSzdoHAyG8DuSKILsz3V/YjmctD0cIqrJFHhX0IyKLiMyFGLWWqpUjoJ9+lI5EOT
	Neq6nj2e0drlO26Rk5rBKcsY//gsgyG1FZ7cJWi+okN3Th1E/RFA72ChHmlwOsYY
	/y0LZQMx2X4dZWwCs20fr1APvuvjekxqcCS2oiSfh9MnvURZ5FjMFqNY8HpkzcR9
	kfDw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797260986; x=1797264586; bh=0KpK5EgBvk6j/OxLiuilNbQZcpVE
	c0exZo2A2GFaBoc=; b=Rqj7OrhaymG9KtFF7cxhAi3ISpNPftc9FQU9HZM8DKPz
	rohcmuV6aSfALMmRGymPwXNAWGXMULD6y/97W4PzjZtRwkHyHG7hXZw4GWA59c2e
	sDaH0XWZswj1PYo3uxTbA2cAVyE1IaIBkRgBIM66W9yn932reqxHsGb1pSX8ERvq
	AFhO2+bIBatMgidF1eOxD+Oal8qgr7YabtyYfcNyDAf9CZxXDl7N0Aj7PUacQf+x
	6bf/FOLdRVw46Ru0rDYbu7vi6i+MDJK7gPKAozLXC2Bhtlsp9SqJtlgSzKgRwL7Z
	ul2JRoAvKIASQ2lCdVFjsHqOgf6e0XCTpdZCR0KedQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797260986; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==; rt=PGJwZkB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:Zn3p7XcZ3Kdi3JLYecdQN3tq3J/Pm/+NDqlzElezRt8yBIX
	5evYCmZtkfI4Y8RN2a01+qXry1lr4ifKkgfaAitfDOUm4V/tqWzEVHtR+eD38ySZ
	kLgQ42+Zv+3WKzQr0Dj7k/3JBJcqGgEVoeZ7RF0QlnNdcYLSwtnmEzsoDfAfU8dr
	3YcdO/7DOSjiHS75to1tIttj2IDMI1L0NpzjJovc4EHgOIjI0aQklv2SAlBX0QXx
	u0RFcZKIe4vVPEIKw1iPGQ6N8+25HAen7XEbrVd12jXGCDjLbRmVxoxcFhDJ0Wdj
	EyY2RGwE7zYTHsX+jNnxMBF4ErWXFWqEuxCTP5A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:Z3xclXFIrxUPuBjOyU8AoT6nGh0eMLOUxvP3BZW5kAc=:QIvjB5UrcGuTekVB9+LgUUc1cksB//nxfUH1SXvODj4=;
X-ME-Sender: <xms:uQYga9cefZOnkIn5HfvNsHaHGObB2wD0uajIJ4GedAFmXYQ4QuPfsA>
    <xme:uQYga2AfvvGG3t_VkKow1s1xZlZKHMLhlsHgdKCOmCrHQ-xyWkeoubVoR1yCihhwx
    kbpg_m6xLf3UGTyTUkEWAAf04Itcwaovag2O39T7C5Ja3bUNya7YN8>
X-ME-Proxy-Cause: dmFkZTERtR6QjeMJr57pqfnnzs6tdBrOPDYnPdBrA8hAGcYpVYsJ6Zg8yziugHiFCSA/7t
    Ys1uQRRSJpNMpAbHjqf6MUs/ub8XBXWhy3DvV/C1mP/EsYdsxxNMZklFTi10gj6bOXKeDv
    5/jIti0CR/97XS5KirLZf1ndJemapwvM6cv2mV/7QclzepI4+8se3KL/RX7PbKD0NcTmUO
    O0I1nGWAWp25TYurw+KzdCStaMHA2AcmJsCL+91RfC1hsRxVUcA3+wSHeWZvj/S1WR/Edl
    cFOdZEf6ZlBHNY3xFCtgAbwzNpMXx1P/EamvzBZ/zbPo5emgHSdrRtPo1JqvflvncZytp2
    k0r7Er4TSqM2IjJ2gMjMMY212IWQEE3WsXs+b5th2dMbUQ1UFIK17MzBCTDu0//jmNycl0
    5YLVfdcZo/mOLTMziFQsyPoHKuSQlLAOu+ZTmUcUpKvgHm1vFoKfajdZtpQypfJtYfwLoX
    6Gn2aWvcf6zOAxnd/jiPX5ZmQ8ofMwlIf5SFwqs8UrttMpws7sS2lQf/XEHh/HRnLZjqrg
    HgBws1UhyO4NL6Rnora0Hm9Jdfy5u2TpFwLPNQdIXQtc+Obv/muSSaL29YYGDoCGkwf1Lj
    UxrzS3+NoXlbfkD7JvQicqpYzGgNPJRZPVbl+qmvqAjDXQLkIccNMgBi+Hkg
X-ME-Proxy: <xmx:ugYga-dU2e2vnBKa8C2FJqMzHfhw-UtvZHeJOpszXsVtupSVulSuwQ>
    <xmx:ugYga9GjFSHzBadbDlNYoMPXw9FGW_qIqA1VwKvR9aG5XLdbnVFLXw>
    <xmx:ugYga9GWPCL8iMIBAKRMFc-JrIXm0JD_sVqYzZdrLCD17nY3I3bYxA>
    <xmx:ugYga-DMmlbeMBknuLv0YYFImfxQ1CaeQfKhRELEqkmgul0CzS70aA>
    <xmx:ugYga8w679T-hnGd-aH6xc81qEp2HcHLStBVhT71XJibXJ69HPcfqC1v>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id DF3AFB6006E; Mon, 14 Dec 2026 10:09:45 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: ALwhaNyRGprN
Date: Mon, 14 Dec 2026 10:09:25 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Alexei Starovoitov" <ast@kernel.org>,
 "Daniel Borkmann" <daniel@iogearbox.net>,
 "Andrii Nakryiko" <andrii@kernel.org>,
 "Eduard Zingerman" <eddyz87@gmail.com>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>
Cc: "Martin KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>,
 "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Emil Tsalapatis" <emil@etsalapatis.com>,
 "Ihor Solodrai" <ihor.solodrai@linux.dev>,
 "Mykyta Yatsenko" <yatsenko@meta.com>,
 "Shakeel Butt" <shakeel.butt@linux.dev>,
 "Christoph Hellwig" <hch@infradead.org>,
 "Matthew Wilcox" <willy@infradead.org>,
 "Darrick J. Wong" <djwong@kernel.org>,
 "Christian Brauner" <brauner@kernel.org>, "Jan Kara" <jack@suse.cz>,
 "Shuah Khan" <shuah@kernel.org>, bpf@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <20261211-b4-bpf-file-readahead-v2-0-4a0e6325a0fb@bacik.io>
Subject: [PATCH bpf-next v2 0/2] bpf: add a kfunc that starts readahead
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

v1: https://lore.kernel.org/all/20261210-b4-bpf-file-readahead-v1-0-16e5cdd35dfd@bacik.io/

v1->v2:
- The selftest calls fstat() before it unlinks the file.  After that it
  fails on 9p with an older QEMU, which is what happened in the BPF CI.
- The selftest doesn't unlink the file twice any more.

--- Original email ---

Hello,

I want systing [1] to run without root.  It can't open the programs of
other users then, so it has to read their symbols from BPF, with
bpf_dynptr_from_file().  If a sleepable program does that, it waits for
the file system under rcu_read_lock_trace(), and everybody who wants to
detach a kprobe waits with it.  If the file is on FUSE and the server
doesn't answer, that's forever.

The program can also create the dynptr under bpf_rcu_read_lock().  Then it
only reads what's in the page cache, so it never waits, but with a cold
cache we only had symbols for about 30% of the user space frames.

So add bpf_file_readahead(), which has a worker start readahead, just like
readahead(2), and let the program try again later.  With this we have
symbols for 98% of the frames.

IOCB_NOWAIT would be simpler, but it doesn't guarantee that we never wait
[2], and FUSE doesn't support it.  A bpf_wq doesn't help either, because
its callback runs under rcu_read_lock_trace() as well.

The file_reader selftests pass on ext4 and xfs.

[1] https://github.com/josefbacik/systing
[2] https://lore.kernel.org/all/aRxunCkc4VomEUdo@infradead.org/

This is against bpf-next.  Thanks,

Josef

---
Josef Bacik (2):
      bpf: add bpf_file_readahead()
      selftests/bpf: test bpf_file_readahead()

 kernel/bpf/helpers.c                               | 190 +++++++++++++++++++++
 .../testing/selftests/bpf/prog_tests/file_reader.c | 175 +++++++++++++++++++
 tools/testing/selftests/bpf/progs/file_reader.c    |  63 +++++++
 .../testing/selftests/bpf/progs/file_reader_fail.c |  39 +++++
 4 files changed, 467 insertions(+)
---
base-commit: b44c1fbc3808f72bebf59bad1cc1a00594b7d715
change-id: 20261210-b4-bpf-file-readahead-6fa464647987
