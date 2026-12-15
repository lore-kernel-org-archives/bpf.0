Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797311176;
	b=j6dXWWhZtc6MJZ64V1ydgNRqINQF0WeDVzlC59sDYb/23tys05tFa6l5YPEytqPbuIph
	 nOgUHP+fR3nLZniGKESLzan/XF5bLbXWUTUnrW7IRxDX+RkPFNqerxPhNEoN/GawozOba
	 6pl0NNrZV7eRoEk70Xcp+Q9J1SwvhC+SAJBwd0hoJm7cxdA3M/UMeUHvmVP/dOyVHXAA4
	 TLcd2VYLUYjfTLI5QMHRffGc8q6ULq6bJzuF/4sESsX/P45BkUAPt0fHL5Y3kiJ6ZymYT
	 ow2/nADAiLU2Hwi9Qa/mYyb1ALd3PkMucWjPX5micjCkO6ZkvdicSkJ1LAlzJD7p5sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797311176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=0LuxnNgON779r8fvfP8M0PwIxdMCvRKb4LStpZcn5QU=;
	b=4FX/iNFgTfx5264SYy5bFjYkyBPNpCt3XNTFEm41BsAFav/h+9SefQSXPOX5pHfzt0gL
	 F/sFUkbHzSc+fuovvkzwgJkXFF54maSyl1ZlqwKLO5bZFB2dPIa9xw4n80E6yGaazEZG6
	 JmRHGmZaZ36bGxTMXtyjVCd9gV4yGidpC1eHzRZW+3Lxg2uEkVmYD8U34slnKTWCKB0KK
	 mhPlrzYqQ0cebwixDVE/PgJWOlc0BSZkQFajX80hyfcApw/BJV7PvkVGlRgHMw5w1vUrk
	 XnLvZIvziE5RD4rDauQI3rmtyxbbkRJTcPLCqelv5S0kgfzGqe2Ae8UVuoFZcA6HDbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hzVlCtKE;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62205606A31D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 05:06:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62205606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hzVlCtKE
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8b2f59de176so206876b3a.2
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 21:06:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797311176; x=1797915976; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0LuxnNgON779r8fvfP8M0PwIxdMCvRKb4LStpZcn5QU=;
        b=hzVlCtKE6abgdBPgpHGFUT3JnLdRDyM+RZEDVuJR+nY/RQseJdUf4nRreM3COWfX8h
         QoChqI28ulW6rEoVbXW1cbELN3gLRL8xWO7yNjCEYBKT1qEK1gx7xU+5McIO1pkiHDhn
         qYmCKIJv8AMa4/mVD7jLzej/4fPIK41hyi4XdS3JinRFAARwQTBVptvQEmd8hBzSi4oa
         3Zm0veRx7pD9bAkKi9aj6ouksugQvo6vNBOPJTd8daDza3rkiT+o7c70kpjtJULuDzIK
         k6ivoDefFXIBjGEAwUbmHwJnwt/4W5aO9D5NE0143i4biss6DfVAa5a3gdLF4PcMFf8E
         OJiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797311176; x=1797915976;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0LuxnNgON779r8fvfP8M0PwIxdMCvRKb4LStpZcn5QU=;
        b=EtHlRPJFDm/i0VWAUfAnI+Np/XTOmHZkmBe0r/ve/o+ZLF9yaNJW8p6HSmeYEk2psQ
         6pxdpbFhW4NLFxeLI0392ZwKMmXXBR3k/L/nhDT3qCUuZckhHBA3TUx8dbElHDebZKOK
         uuZ9BD245Dr9gSp0PvbLbkLZvRdQg5RWrvp1sOy4o1f8usksLIRTjDu90zKX1zq5EOz9
         wVEJ3BIMaBDCGf16ov6JJ+OFyUpTNWZJtm9lahlTDB2lGABQk3z4V1pR++eSLjLuQhWw
         v4z+ROcKiWFUEqn7MTRbkmjI5MrENsHVWm79nh2QO1Zc6SrYotRlDGwiD8hOTs2thXZB
         LJ6w==
X-Gm-Message-State: AB4q+uEcvVHTYtL+TQC84MJqT9g9Jm33Wof0Gm9K2PyB70yfTV32pgQS
	coif24Jkbs5GE+vnSKvdiXuQB4ND2FxzpLIhoqezCCOiueKK447eN0BIiiu+hg==
X-Gm-Gg: AZFdTZekmW8vmNkgKqzXfUxOblteI4ufHm5KZcgtJXnRAMzq9TVTv4jhfjzOiD0y1Q0
	50nML0cCn7UkBuvrvdd2AVHoSA5QHrug2WYjoUrTdQnhdjiW6wljgTv3AfJdhjd6GCuFuHULYk5
	LWATHHVvpllPPpTr4L+pFxQMnTFR8iwV2uPYCOHNuQyNo1nRyVt1eriAoTeGQM6zOgQp6qhFFZ2
	vArStMtJrqOwSdZ0Uzg+PzkbrKznjTg3QM4DyE0yQwt6kwE7wJVONnU5P8HCoUEdp4WprAASLZP
	qqwqC7cqh0DYnvn4WW/w8k8AY3vsE+/4WueWWpVrS/zyOg1aWi1Sfua9Lu8adJw79gG7pAPt6WH
	JSv3IeR5IB4Kabu0t3S+XNWpKwh+ZI+mBM4LZ7Slq2DMeGUTkIz38pIqVCi7SKZUAHL8cTWS6FZ
	Y6LyRxM9H+ljJxLPC85dfaSP5W0b7mwPWGQyM+d3kbipKpgVC8k3XS9iOjtKP9ZCKHX8ilwCv7b
	nwiWyxWUlzOzAlbPQh9hNreZToaNtfDAQ/3V/TNKPw9/N6COWRYuYIjkeQ/TMGgO96fhLod8Ron
	lpO18OHudw5/mGonmSAzPUrQp8sSGkjM7OXEdp0u7bwXrQ==
X-Received: by 2002:a05:6a00:18a4:b0:8e3:8df6:2d82 with SMTP id d2e1a72fcca58-8e9ea9c5ab5mr6534460b3a.27.1797311175299;
        Mon, 14 Dec 2026 21:06:15 -0800 (PST)
Received: from localhost.localdomain ([167.205.22.105])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7ab763bdsm568955b3a.56.2026.12.14.21.06.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 21:06:15 -0800 (PST)
From: Ahmad Wicaksono <supersonix03@gmail.com>
To: bpf@vger.kernel.org
Cc: andrii@kernel.org,
	eddyz87@gmail.com,
	ihor.solodrai@linux.dev,
	ast@kernel.org,
	daniel@iogearbox.net,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	Ahmad Wicaksono <supersonix03@gmail.com>
Subject: [PATCH bpf-next] libbpf: Report a value type mismatch of linked maps as such
Date: Tue, 15 Dec 2026 12:05:12 +0700
Message-ID: <20261215050513.8307-1-supersonix03@gmail.com>
X-Mailer: git-send-email 2.43.0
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

When two objects define the same map with value types that do not
match, map_defs_match() reports it as a "key type" mismatch. The linker
then prints "map key type mismatch" although the key types are the
same, which points the user at the wrong field.

Report it as "value type", as the check just before it already does.

Fixes: 0a342457b3bd ("libbpf: Support extern resolution for BTF-defined maps in .maps section")
Signed-off-by: Ahmad Wicaksono <supersonix03@gmail.com>
---
Tested by linking two objects that define the same ARRAY map with an int
key and an int or a float value, with libbpf built from bpf-next with
and without this patch:

  before: libbpf: global 'shared_map': map key type mismatch
  after:  libbpf: global 'shared_map': map value type mismatch

Linking two identical definitions still succeeds.


 tools/lib/bpf/linker.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/lib/bpf/linker.c b/tools/lib/bpf/linker.c
index d537388d49..840bcc8e9e 100644
--- a/tools/lib/bpf/linker.c
+++ b/tools/lib/bpf/linker.c
@@ -1718,7 +1718,7 @@ static bool map_defs_match(const char *sym_name,
 	     && !glob_sym_btf_matches(sym_name, true /*exact*/,
 				      main_btf, main_def->value_type_id,
 				      extra_btf, extra_def->value_type_id)) {
-		reason = "key type";
+		reason = "value type";
 		goto mismatch;
 	}
 

base-commit: 6e5c798392f3189a3e76e5cf52cb917460521052
-- 
2.43.0

