Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659836;
	b=5P3W7AoB7nP+X2KRm0CgwZYMtCEcjfMPNTuJZE9cHFCVxVIId2NP9XmfaobnXdsr7o13
	 ucHyJ0+5gwMDCpnMTJEWIsWoma0vOUvgcgFt+WR4KSF5jpT0g1dH/aDilWBzqUmT4PzBI
	 NH85ZuZRBuolRwJ7bXSk5mYy8Bb/Eu/NV8hBixh+FN+wKoyBru+9J8VPxPlYsa6Bfl20g
	 9QDmrCxsmhyTeyzW0VgRkqTKXVRbhThjrnQxAl2IhJvRRiZfaMR3ByjfJmTlGhmz4qnlZ
	 p+b/s/OrraS24Im0NP1+HA3jWyr8EnYngqgoByu9T7I1ZUh5aZawm0mMc42xTWt+N9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MFFD0RzmanZQI6F5FYoVnk/VZRmIyM4Vm3trfWKE+yU=;
	b=l9QPL5jjXIuu5xivzlo2pAhCIqUnxVIX4SvKJ8dM2PuyaeiGqo17saRtaHLCq+yK/DFI
	 sv6S5nvHKbbpzdKCvLBd1u+/kup2fMbVL4dzN1JyQnl44D3aVHctBvckNxn/Bc/PZs+zP
	 omQ2NFRA+/a0kzrhbtpbv5eAO3GRijuSBnXE989oqy4DfjMatkgTapKDSatUCPyId2q4U
	 iGVPiie6sgCL5OHApomVD9vneAtPBMNm7E/Jr/2pWRSG32gw8SW6XKrPUtoH5Y6KJIE5C
	 IoxFJkfM5k0WMy/9I25bDgFNzqoBtzYYR4/8SyfWNTN9RshQ0KrC0VFh1KNcv/bYPbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OGr86LA4;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2272B606A31F
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 16:10:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2272B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OGr86LA4
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so2604767f8f.0
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 08:10:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796659834; x=1797264634; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MFFD0RzmanZQI6F5FYoVnk/VZRmIyM4Vm3trfWKE+yU=;
        b=OGr86LA48jqlPJNVnGfRRKNSoyPjQ+3M56mNQr5/8H8NXhPOJ0+vzQLGNmiT7HYUbf
         ijg58do42hjNgTCR6bxLnLTG+WecWfKEv0m28JbqVizZ6n3pPxTHynF8O7LUsaUXPXYe
         /1QQ7XGnBMYQ8DwUAKRupS67rADQywmJkvaXtyaMzxjOlr+BUHtqoM9bPOnRi92HqSY2
         H/9GhtlRoginEp14Yf58EhDNd3jiYommf2IH60wKOQeprViSIIK3gTeiDvIHUiB1wwPC
         zQloQ2+dE+2cKnCKuUk+myyS/SP/Ah7pAhRpciQHARgZnVD8MtphvBJx1TPWfndDie4w
         d8ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659834; x=1797264634;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MFFD0RzmanZQI6F5FYoVnk/VZRmIyM4Vm3trfWKE+yU=;
        b=UjUNx8Qmcs5mlSl93abOV2ODu3DwxThOXgnLJ+Gnble+EDgAH16k/dAAGUQ90rWfX+
         SL62eXY9UnCtXH+N7LWWFjYA3SJ/RZbtYOZWWZHKVMAJbMi9m142uGyxDZCoua6rxMSO
         /remhVeXdWzS4G9FhwYNTT6tsGTDHsRdfC9zNTsm+VtcuwzFq18ddBN0F0mIBJwNZpku
         +lGKP0uYnGigu3gkIGmzqKSpM/T3fSHVQnas7cxQeleLezNpjmh5Qzg7H9vfHYu+gJNw
         dAuGWZlfK68digMVvEDPUvSgf8MaBZyz1Dga69dzyP56aGl6KMUYy98j+hfJ556say9k
         nZRg==
X-Gm-Message-State: AB4q+uEOOP9SZkXbHacyIjiM/UO9rqkfGXmjO6GydP+thvqwGLtybf53
	t/1/mTz09z2B/u/Rm6ljuViIToQ3tDLsJw+fSMKXR+G8z31sCdvANT68e4fJ0HxQ
X-Gm-Gg: AZFdTZdrsXr5CIbJueaWv/lQsrJ3SjBn9+EjGpqu3vwuG60Eu853m3oh1psVWFuYjM4
	Yz7eOomsmm0B1kdc6oYBkTrdOc28cjlDHpP7JMuyoYJ3cOjzf9xAfUZzvBpyUIEfq7GwpTHSQMz
	KcNinx72N0jeDY3Is1XMxQqz4DRUoo5qBwsOlh2TbtiKaGnYppCpcwemse75XYadZ12tYfzEyJH
	KvWrpMcHvAZ1nxbUXzbUyL7QLUEgfWr8zYz5YTu2uv8YPK/f7ad8HNWyRvzi4WEvS19sE8OA5hv
	PfrMgfH37fxSmLF7s71koaR4fQRuSX2/zvYEUOx+4EKBYbQJtlGtZYn2k3NJts8A6NZ2Zc7bPaR
	zbSi32o6ANHzQ2SijdybqtnUxqYFPIp4TlNEY/376KCxU3pUvTueU8B40veIJUSsCmgCd11H+s5
	6E1NvfvRm42uQq7ecxIEYU469xLMWhoi4SPUjrcdCmyqOlXqr5wDRXNyuz2u3JhQd/YJ/8h/QFo
	r+U/KzKZlhMLFIJId9HxT/5yiSWR78jVZ0XOBRGXIWLJ/9hYfPGT1MM20rmbtc4+OBD2y86B4Yo
	kksEZOvTa1V2QFSxP6XOyCl4FiI/9wycCUTrGnXqjWTzTuo=
X-Received: by 2002:adf:e007:0:20b0:48d:f852:c66b with SMTP id ffacd0b85a97d-4cf4b0af32emr21300081f8f.22.1796659834396;
        Mon, 07 Dec 2026 08:10:34 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e113sm25427835f8f.52.2026.12.07.08.10.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:10:33 -0800 (PST)
From: Anton Protopopov <a.s.protopopov@gmail.com>
To: bpf@vger.kernel.org,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Viktor Malik <vmalik@redhat.com>
Cc: Anton Protopopov <a.s.protopopov@gmail.com>
Subject: [PATCH v3 bpf-next 2/5] bpf: Use the prototype of a module function in multi links
Date: Mon,  7 Dec 2026 16:22:20 +0000
Message-ID: <20261207162225.83915-3-a.s.protopopov@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207162225.83915-1-a.s.protopopov@gmail.com>
References: <20261207162225.83915-1-a.s.protopopov@gmail.com>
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

A tracing multi program loaded with the BTF of a module gets the IDs
of its targets with its link. bpf_check_attach_btf_id_multi() takes
the prototype from the ID, but the address of the function of the
same name in the module. Remap the IDs as at load. A vmlinux ID and
the ID of the module function of the same name are then one target,
and check_dup_ids() refuses the link.

Fixes: aef4dfa790b2 ("bpf: Add bpf_trampoline_multi_attach/detach functions")
Suggested-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
 kernel/trace/bpf_trace.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index 2031c3727320..908135a368d2 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -3918,6 +3918,11 @@ int bpf_tracing_multi_attach(struct bpf_prog *prog, const union bpf_attr *attr,
 		}
 	}
 
+	for (int i = 0; i < cnt; i++) {
+		ids[i] = btf_remap_func_id(prog->aux->attach_btf, ids[i]);
+		cond_resched();
+	}
+
 	err = check_dup_ids(ids, cookies, cnt, log);
 	if (err)
 		goto error;
-- 
2.43.0

