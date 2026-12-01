Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124496;
	b=DqWBXoDcGkKJz7H89R92j2Ap7CH1KObiP9t0t3hrW2wTVkmkxi2RgY12bChfgF09T3Ll
	 uiMhyMMN0IF3lv5VcEXbQgcq6pW+F1DtdGGboh4jazDTLfwniccA9eG2kn8W3KLYgAA1F
	 am2E2zP8tkl/3ZeI+jgB2NrC0IYpP39Fm5VyRrrHFzMKKSLeJN6g88DP+fo4ICYhAIruf
	 NjPgD6XUHeBwTBqhlIWvEPGckQAScgZvjD20inNmv7m5UuPFLuXddZUWcIPm5CJrrRqu4
	 1Z/ESO6GLBdo0nwNEYMm2synqhb0JUo3ZVYBBIwrEoYuUjVHArbWz/nmv0ZFTa7k0Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124496;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=uhccIqsqsGET8Pbf7H0Lql3UPH4ctZPOnq/IdVwPApc=;
	b=0Fc5RkjfGgQ0VHZJGOOa49LLj8StCC49Fk3mIxan2Csz1UIvnxVPhSo4F7bk9SNe1Lli
	 wePpMGn8q+QZCaUYGQpA8jadTlgYzZZ1pDuviy49qQpHFAYeUja6d8JRW1ZxTqbbJFT/m
	 SXI5wDa+mh7qTHDfk8StHPcQSdv3TmUBJwS87dUOYHdRtrzVKBTUX4nQ9HytJSCmj7wp8
	 UWbrzHIoqmOlIAWhXg/IGn4q6djv7Hx3aiJhsaS0Uh9QlvuSsK/d5BJsA861+6qCiotqe
	 OEsuQYW590FWNwECR2smBVzb4eXLgS89nznTY6NtBx+KBLgSM3Cx1T+YRiRGenVbXkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Rkcd12R/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4F0F606A31A;
	Tue,  1 Dec 2026 11:28:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rkcd12R/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECD191F00929;
	Tue,  1 Dec 2026 11:28:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796124496;
	bh=uhccIqsqsGET8Pbf7H0Lql3UPH4ctZPOnq/IdVwPApc=;
	h=From:To:Cc:Subject:Date;
	b=Rkcd12R/o5F0JZ5yWgt7XbrJhe0ppo1VUJK0G+7r9vC+564hZWSa172TWkmkVhlJ0
	 LvHrbRqDlOEPLvPFo3WPsvobcrDSWD0SaPOW5SXnXXuvqx3xHWmfx+8q5ytRCzrpqs
	 nDP+XQR9JSzvTjq5WjIAiBiX4xIF/j4GsFS63h91zHVnHP2w9J08G8xTg21z3/ENVG
	 8lUeDOVXaqNxuLEQcKV1QyJd5vi2a9BMQ7FVXbJzs/09SHjSBk16kPM0IBrXRArQCN
	 g5+4MBg36ZSCLNRXkWVoAAnsi4gOHV9fEYvH2lcuddVxyvydZUsg7ME1AX0O8hUhRu
	 1yc3ad1pk2HIw==
From: =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>
To: Magnus Karlsson <magnus.karlsson@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org
Cc: =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Stanislav Fomichev <sdf@fomichev.me>
Subject: [PATCH net-next] =?UTF-8?q?MAINTAINERS:=20Add=20Bj=C3=B6rn=20T?= =?UTF-8?q?=C3=B6pel=20as=20an=20AF=5FXDP=20reviewer?=
Date: Tue,  1 Dec 2026 12:27:58 +0100
Message-ID: <20261201112759.1235165-1-bjorn@kernel.org>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm working on AF_XDP again and can help with patch review.
List me as a reviewer so I get copied on changes.

Signed-off-by: Björn Töpel <bjorn@kernel.org>
---
 MAINTAINERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 9336fa93ce38..bf56122fd3e1 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -30570,6 +30570,7 @@ XDP SOCKETS (AF_XDP)
 M:	Magnus Karlsson <magnus.karlsson@intel.com>
 M:	Maciej Fijalkowski <maciej.fijalkowski@intel.com>
 R:	Stanislav Fomichev <sdf@fomichev.me>
+R:	Björn Töpel <bjorn@kernel.org>
 L:	netdev@vger.kernel.org
 L:	bpf@vger.kernel.org
 S:	Maintained

base-commit: 02e8a63b4685a4321c60d562edabecc097f4a0d9
