Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357792;
	b=F4GF8dILqLGSpVvoSZ+txyNhZlZXLph+UbA8tLjrpEHz5xCAam1SAu3sqK+QoKpk32mi
	 MhQZ1+KhWH5VsQGlHZrmv7p/mRctaniW7sfc5tLi4qF52Yq5jGAmnJlYxFk+kuLqZHI2d
	 M85+qaAcVLc1wCRMPFuaM6vcgyAsEpbBghaVnqFZGbHPJmRgmD6TLioRngB9t2Ox/fCpQ
	 bmlRYj7rNS1g738CMTHfxqQJg4SMQnhL8ZIdV+VHOK1D9RUt7y/gX8FH4nxRlKf1wZkOR
	 mlDtPR6gXbBjQJtbIN0Lc6k47wlrunlyVsvIOu+t75lPb5XiGShaqSmdJ7fTiMrnFng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357792;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=JCWhycB8Dava81nqrnq3NHyG0mE0BS1Y4SrZaruIjPI=;
	b=HwhQfeRT8a92SxaIRdPqyVzIwxcuSOihxYatsqarOrjqM8MLUnjGtPiNJKMumwe7r5nE
	 LelROrbTr5/JeRjvq3i4qlEsTu5h+ccMG+ETRBfWu9Axy+8yt8v6IJ2V7qAAqtLcqHg5O
	 cXBHidL1sPhCSI7u6+PWQvmKBAvapxbWEy6xEAyn5s99iE//QOLrkahk0zOo8WDxn7lgH
	 BM65JWPxkF8wgZr4FAmXdyXiipg7en1q+GhJlUStx2atkwZ4MnhPYcEkTj3HLZacDHDsJ
	 21Jz0vFs9EAvSyHdLL+D3wdTdVwhKYQXfsC90QYVVCdmcW7YTiV7kLYAIn34BjVftvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZmYo2iCu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71CAF606A31D;
	Tue, 15 Dec 2026 18:03:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZmYo2iCu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 680EC1F00936;
	Tue, 15 Dec 2026 18:03:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797357792;
	bh=JCWhycB8Dava81nqrnq3NHyG0mE0BS1Y4SrZaruIjPI=;
	h=From:Subject:Date:To:Cc;
	b=ZmYo2iCuaMlbokcMHFht8PtXGYEgF/S+c0eZ8UCNR3dNtamPHn1c6lIW2KY4qPyBZ
	 iH58sG+8GSmUEaJyUahQXBzpKMMayDqZ8x7eghXYcV81boPrWbu6AxG7JEOuOehUIm
	 Uzhm2uqpstsGdafXqpRoISuS8xI+2z+CKtcXltDtIIpbxz0Cc7hNATA4F9qf9TQSgo
	 N7B7GjKtjGJEhq+ehLKrh5BIZM8PD8pVTvC6Zy4gHoRbgySkW4/UuFE5FbMn08TWYD
	 B1XjQ5IDNTjyK/eJXfAGNJAObY045/yRhUvZ1T6QRWxZFyE99QQE6XXiIdfVlW9ipv
	 sD91dvcsEUMjA==
From: Tamir Duberstein <tamird@kernel.org>
Subject: [PATCH 6.18 0/2] bpf: Fix missing zero extensions on pruned paths
Date: Tue, 15 Dec 2026 13:02:55 -0500
Message-Id: <20261215-bpf-zext-6-18-v1-0-d32a88172720@kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yWMwQrCMBAFf6W8c1fcUELwV8RDN250PdSS1BIs/
 XejHmdgZkPRbFpw6jZkXa3Yc2rAfYd4H6ebkl0bwx2dZ8cDyZzorXUhTxxoYCcsIYmXiNbMWZP
 V3+8Mf+CAy9+Wlzw0Lt8V9v0DRY4ceHcAAAA=
X-Change-ID: 20261214-bpf-zext-6-18-412b1b8fb6bc
To: Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>
Cc: Eduard Zingerman <eddyz87@gmail.com>, bpf@vger.kernel.org, 
 netdev@vger.kernel.org, STAR Labs SG <info@starlabs.sg>, 
 Tamir Duberstein <tamird@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1455; i=tamird@kernel.org;
 h=from:subject:message-id; bh=zOEgawPSNPOLekcfs2lkMJmu8mFGc6Q3c50gDo81whM=;
 b=owGbwMvMwCV2wYdPVfy60HTG02pJDNmKDddzzJb6KXGX762bGSHq0tIb6ePiwfokO+ZOrL5XW
 bvR1VMdE1kYxLgYLMUUWRJFD+1NT729Rzbz3XGYOaxMIEOkRRoYgICFgS83Ma/USMdIz1TbUM/Q
 SMdAx5iBi1MApvp0DcM/1b4pET9Ldq+qXKKyKOOK3VKxbdciU8w31yeURU6yWqdozshwmeHHp9s
 1ss9ecxeunZud3uZ498bCKy2pazZeq3JmlTvODgA=
X-Developer-Key: i=tamird@kernel.org; a=openpgp;
 fpr=5A6714204D41EC844C50273C19D6FF6092365380

Please queue Daniel Borkmann's two verifier patches [1, 2] for 6.18.y.
The first fixes zero extension for scalars and the second extends
the fix to arena pointers.

Mainline adopted Eduard Zingerman's fix (7ce090afbf72), which tracks
upper-half liveness separately. Daniel's fix uses the whole-register
liveness information already available in 6.18.

In 6.18, is_state_visited() and frame_insn_idx() are both local to
verifier.c, so the new helper can stay local too.

Aya's integration tests exposed stale upper bits on 32-bit Linux 6.18.
Aya works around this by masking off the upper 32 bits. Without that
mask, all six array, per-CPU array and map-of-maps cases passed on
Linux 6.18.68 under ARMv7 QEMU with both fixes applied as one patch.

Codex helped adapt and test the patches and draft this cover letter.

[1] https://lore.kernel.org/bpf/20260805184444.292828-1-daniel@iogearbox.net/
[2] https://lore.kernel.org/bpf/20260805184444.292828-2-daniel@iogearbox.net/

---
Daniel Borkmann (2):
      bpf: Mark pending sub-register zero extension before pruning a state
      bpf: Mark pending zero extension of arena ptrs before pruning a state

 kernel/bpf/verifier.c | 44 ++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
---
base-commit: a3c82e3f4eda6662daba4bc5b67b4078cc76aa60
change-id: 20261214-bpf-zext-6-18-412b1b8fb6bc

Best regards,
--  
Tamir Duberstein <tamird@kernel.org>

