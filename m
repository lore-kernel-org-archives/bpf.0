Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796061164;
	b=Un3JoM78IcsDIhQIErpQoeqaDOkxfIKpmJWNRlU/KHwfZK6oRiHS1FpiVpdEY8Jgj1oh
	 jDAqan0zPBPuRD1XyFL4L8gvXKzHoJLWP4oVjtybwuQAsfkN3Yuyp4KXmlyOqil8wrtJr
	 62kYe5H3m5w2e6xC3jjscZ8RSFKL+YhICQeVz4nhKuTKiwDErEjTPzJ+VNndwshWoG4bW
	 tC+j0LsVdWfgmxbrkkKEQbtZJzJMTNnYGM7ClyZPAEJlgREdXLGkZxNb+h7707dbAd7UY
	 cl8H1gUb87eXTpssLa7lgj1QaNtjWSmhc2ozRCosphbGBkLzLrQcAZoGO07NLdAK8Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1nPJ5eqLk72kUnRQepnr45AZyX2qDbTH2z/+Sv5KUHk=;
	b=2OGVBXoWYLRihcVEaNbVb/N6en6VULUnojOkvwoMfnkRXWHOC+LWkQfpz7eXOC6qbnUi
	 EWmsu5LKyPrENjATWGMF0EMyoE2+3jmnDqXr7iFBK4ajlSDC/blhoc4n0ENFdUhUI4z41
	 dfMCyWEQyZLmozxJurt4SFxIk0Q6reIf1N1PhZVOo9dss1OmLU2BW2WF//JE5fHa1bQir
	 QEe2kSZ245+vHhECWa5cV8vOzBfxwWk6jIe1oE/tpENp8fkl4p3zDkXFKcvEe81ClMjGK
	 HhEYFt1dP7aqCtZq6qfo8M9eaE8r2H6C5gZ26VBek56HK+Lz9leSoPpzH3NHGovxWig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oTrnO9SA;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21AE7606A325
	for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 17:52:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21AE7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oTrnO9SA
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-48e3b22e971so5592245f8f.0
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 09:52:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796061162; x=1796665962; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1nPJ5eqLk72kUnRQepnr45AZyX2qDbTH2z/+Sv5KUHk=;
        b=oTrnO9SA10HngHUIS7Q7HUj3qPt0KHaYo4nIW4nZs7WV6bDvHGXxMKBE4DEJ1TeGuC
         ibaFb0vn7AMjZgjHYFeiDn3OpxTPl/asXiBfL2c/JqxGOX5GZ2Bl/Vsyrd7MQdv45zxr
         6Hay+zKszIS1qu14cFCM9jaSxzX0Xt1QedPhd0JiCfzULhM2sdmIoxriif9EuCkfwWvs
         idgzDVCfqy/DzICl4tYJy51TpSbIcOrC6/I0gfJkkv6+qCS/0ORU79JnD1qG/OLSVnnC
         g6MdtvL4Ni04KjxZ1Gd74Wl/6AmtyZuBcEWOMA7cBDV9+bnQJ5BR6USFE5MoyusIPGLh
         FoFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796061162; x=1796665962;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1nPJ5eqLk72kUnRQepnr45AZyX2qDbTH2z/+Sv5KUHk=;
        b=JBDb7lkVuH/rJdoWJM+Qf8fz5yhFRMoFxNIII6haSIfLZ6tfkD+qIh16Eo8cRUAfNK
         dynX4M3PKvHisfYixmBR20SwVIAnEkcK8wl98/braJ1GvFrcFxFNIc1z7+W4y+0jlKcO
         pgxkx7IuxZPiVaedoWET7Rhlx6H14H2QIrWMKTRPorBL4sRUUCFts1FRZVLzDwlGEZdJ
         ZWtVRShD56aCS332xCMClFN/H/tkEnPg3yuZ11YxNcS6IKt4oVQTjmck52gdwsWiYrM1
         PdRyTkOuzzS/qyvhrERQQpcARGZzykmunxAmCTFAr+u2EI+NdKb3OEqObNo94HlvS0bf
         ZeFQ==
X-Forwarded-Encrypted: i=1; AL+hErGQVWYQXAc9ICiCh3sYQT1u0CmJmfG74FD9CXnDh984k3AlbL+aGnwsOxfNxJ02RcVRP54=@vger.kernel.org
X-Gm-Message-State: APuU4Z98Mtss/+KqWwWx1WdzKr/6/TcaVySimmRJc1o9Fc0HjWVazrdW
	NeGsbANUwb78B0/KJ3m0qDp0Q832kiOCiHRfjKoC7YJprpXzdEIDWh1w
X-Gm-Gg: AZFdTZcH2FaeQT+lb5CPta/mnLEE8z7IcZA7rCkxBLpyPOsHMGk0xF9IEI3iE/6eEHD
	PYRFojRwMBUwnw5jmDb5uc1Ng66+hC8p7KybMdBV/6FiAyGw0DmzPNxL7UtEU2D61ilDRNIbNKk
	+Pfo1izdDtVxx81r4nGyVi+SBf40M1uyk05AZtpEFGEMDpPtBe3FlFCF9iOD8yG/fBfS4Ig5fMV
	6pZG6f44JwPqi+N34+Gise7Vzq84BiggAEeBo2E+Es4nAw8y8BaqwY/EQ/S4tXZ78IyTNpfWFxX
	8ci8NJezFt7CT/Y5wGTMHc3xAVbMkC1pLAqd/OZMDo/wyE8YdNFGP7mD/gJioXUx2O8AKUBTGQL
	iaPBzO6mjN9d6eWINpMceaMuOxfzec0S8PM8BPGxh61ouYoVpi2p1Tim9SlXa8aF0q4J8T28r0h
	OaIvuAuUvGOxb3vJq4iXvAEUqdl87t5MLXsD4AOn4rYxjM8x0kM3d0GlfYlslhN4CG6B5kaukMv
	AOwb3fe3D9j8adY3cPT/A4luBYspgH+SuDpDKGNp43+6hbmXNAsMN4WNL2M9ZKxf6UgEKrx7dOl
	R9QiukTw9uK0chrOEfSWKTgdkiKYC+6m8mdXVxV02PRvTyg=
X-Received: by 2002:a05:6000:4808:b0:4a9:760f:1843 with SMTP id ffacd0b85a97d-4abb0d51e12mr67630969f8f.27.1796061162438;
        Mon, 30 Nov 2026 09:52:42 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm55159452f8f.45.2026.11.30.09.52.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:52:42 -0800 (PST)
From: Anton Protopopov <a.s.protopopov@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Alan Maguire <almagui@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	bpf@vger.kernel.org
Cc: Anton Protopopov <a.s.protopopov@gmail.com>
Subject: [PATCH v2 bpf-next 4/5] resolve_btfids: Do not tag functions whose callers break on a skip
Date: Mon, 30 Nov 2026 18:04:21 +0000
Message-ID: <20261130180425.150703-5-a.s.protopopov@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130180425.150703-1-a.s.protopopov@gmail.com>
References: <20261130180425.150703-1-a.s.protopopov@gmail.com>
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

These functions have the right tag, but a program which skips one
breaks its caller:

  vfs_mkdir()              error path unlocks the parent       hang
  lock_two_directories()   -EXDEV drops s_vfs_rename_mutex     hang
  btrfs_lookup_csum()      caller uses path after -ENOENT      oops
  ipc_obtain_object_idr()  do_shmat() doesn't check 2nd lookup oops
  idle_thread_get()        cpu.c checks it only once           oops
  pidfd_pid()              the pidfs file ops don't check it   oops
  ksm_get_folio()          most callers don't check it         oops
  __d_obtain_alias()       a skip leaks the inode reference    leak

Add them to excluded_by_name().

Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
 tools/bpf/resolve_btfids/fmodret.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/tools/bpf/resolve_btfids/fmodret.c b/tools/bpf/resolve_btfids/fmodret.c
index 8fa63cbfd303..401c9b7d3d80 100644
--- a/tools/bpf/resolve_btfids/fmodret.c
+++ b/tools/bpf/resolve_btfids/fmodret.c
@@ -122,6 +122,15 @@ static bool excluded_by_name(const char *name)
 		"aarch64_insn_write",
 		"aarch64_insn_patch_text_nosync",
 		"tracepoint_probe_unregister",
+		/* The error is right, but a skip breaks the caller */
+		"vfs_mkdir",
+		"lock_two_directories",
+		"btrfs_lookup_csum",
+		"ipc_obtain_object_idr",
+		"idle_thread_get",
+		"pidfd_pid",
+		"ksm_get_folio",
+		"__d_obtain_alias",
 	};
 	unsigned int i;
 
-- 
2.43.0

