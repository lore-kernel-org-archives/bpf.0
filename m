Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796505591;
	b=aZLGe9omfa5tgzvHN544soWwzxJJHCoVl+mSPhhw1oQEugg7mzWAgfOJM1qMPBBRExeS
	 tNkw1yZ74u0G5H5+IDffElGq9kZWhXmsYi8wXYJ91rwudsF50SIMqk61i5tPNa8EwLXIv
	 Vnsd+PQKEMwI3LxQPCKyJHmIptMLstYWkf2V/qxMn8SRmZ3yjson1jCjetWkXPyvicvLi
	 hRHeJilFUgCHsxAI6CvfmQRTVmK1juLZRf3yuue3TphSce9QAik0vlDomPLlFTFmvHahB
	 /EP96CgVnBa4AudEa+uzV0XVMB9mdPMHvxxIunUtdbc+Z68qZDuSu4JrptSHjoolhRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796505591;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=qRySX9EQOAZbMFWnnaeVjUA8rHsCmnJ1GS6vQMjkgZQ=;
	b=ksqejAbpXdrg5uXgkoARpxGpx0AynneRxKfCB4H1DEgh/mat9vj/n7jr57z+y/BnummE
	 dAlGhTqdrI6arjsX5x5pIBIapSb2BbYaHNS5Pzac849O57IFDG607UCGO8igtWShbUXyn
	 tXY8TwzUZ7mwm+HMQu7ls2gNnqjLYCd9L6XIcrxFt0ycwmMhVcRlAKEScsB8f8SOCYwv7
	 N7XprwWv6pDl+EqwITWjvAWCJXF2+dX8to+OzIhe20J4w6KvPXwPcz5v7espV/jXsdybv
	 jMKFx/0XZ54ow+B2atRji4h44JyfG9hdYs7Xx8U3jkrzHqcb0ZiyY1g1XWBQ8xWluCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SvgYmVhY;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DDEB606A336
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 21:19:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DDEB606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SvgYmVhY
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a9be758734so1673285f8f.1
        for <bpf@vger.kernel.org>; Sat, 05 Dec 2026 13:19:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796505590; x=1797110390; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qRySX9EQOAZbMFWnnaeVjUA8rHsCmnJ1GS6vQMjkgZQ=;
        b=SvgYmVhYM779ZSHyKmlc4tAzzfHQ7JuZ0A3efuxz3VzksEsinIzRhNVCfeFzD92TFc
         jPhDU4MVFt+nU+UXvD/lmH4R4wEdkc+V5QXtEu3UH7uW2NJmxhHuCzLFCk+4fUERysPO
         6vHGbgrLNWp0Z1CFJZEsApt4DgQ1ocKWL6lDmdI7BQn1bRQ+Fzhb/wvYqGL8XPySMW2P
         AGiVFhUZLne76AMu/U5AMrJxdU8ptVOF4ugFJ97gWW8Bfkj5vCFY1OYOHBNeAVgpAGIp
         k/w7KZbHT1w0tZXJWWH7erzQhsXEEiiX+zMrcvIVSmutA6qv0HuhqCoe9drAJBDjQ9j7
         OtCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796505590; x=1797110390;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qRySX9EQOAZbMFWnnaeVjUA8rHsCmnJ1GS6vQMjkgZQ=;
        b=SJ6hybP36vHWIrnx4g7cz/W7MPc1xPc+x9W4C8dY126Z6aN9sa/LVUDMvJEylUtr1q
         4W9PbCu0jAKVBpZyAaySRUCyL9jvS36THc7z0PMnAdWVZJ+e9y8npV4FIhuQ6j152+gb
         pd8zjYpn4pSqVQ07gAfWaYZCDcCKptfmS2NltKLOFRY0o2zhx4Kl0EZYik+TBBbp9N/H
         WcbW3GWC4fjOv597kqYBbx7dEw0y60hkDiukQH/fq+3n3AbDXqSjdVZQ+h4GAmgtok0o
         ZT55WwbZ3J1UUrvOHtbYF2ACeu2RPUXLRC+YaZaCiN3+lVbHH9/jxF9002ogamvVHD4F
         DLUw==
X-Gm-Message-State: AB4q+uGkaxYNMVki5jX0cOOIF6AMnl+CWhzC/m+TGXPWzOE1eEBCdSFe
	ZmF8ZS8AIBexQEYn+S3xYESGYMEMjuOjeHAG+Gs4TmMoLoblp9KAHGqN5AnxTZI81UvulHHu
X-Gm-Gg: AZFdTZdYKKJ9woj4NPdEjwxEAywG0lE6W60TaxTYRyIeksIZ9Z7wDE4k6pwreOvM67Z
	1hk8eYMcs24+mtP+jtgiUEdtXvfAZ/Tp3BfdM3k9IpRf7Fy1XTX1253R8wzcE57kPw5d5/pRkJA
	I8vnYQY+PGLjTlsvv5y5mBY+5NqxHXUlz5ltPWKDnAM7MUMRjIdf9BgVNdm2L1Qgnj6quB6BJeW
	M84C0jGTqMKkfIETWUET2a72qzdSvGQafiacNePFBE0LucjZptBgGIOGaxjQ4aLAoExrnpla90I
	ZzlGHeDVzSzKgYHo7C/MecaRA++LAHaZ6kkW13sCBsdeTj0r2j5Y30gDrTGfhRtEKD4er31VxWa
	xysUXxV08d49iLO46PNtfXJ6X673dVC1FVvNecxxavc/marZdaaTyk2mmfrTHm3xE3Kdae3r3kd
	H0VJ3yyR+16eCAhcDcNJXiXp/fENFaVkSUQN81WamzpgDWKJwnW4dYrKKdIBuYyBbuFhSj3jJYy
	s82ieWaHpw8G5l+2NzdqKVUHX5holRnAsNlqiFKuMFEh7aqsKJ/Rk+mvxllGX4e7dOYZXQ8LhQH
	Iqsp1kYrRAV0sHyXJI9enkcST0NqgQaU4gZJDucqUE97VvnkliwMKhBaIWSZSxJByo1OZ4svhEg
	UTp8f0Ciwvo/Lkw==
X-Received: by 2002:a5d:59c5:0:b0:4a6:bc53:246c with SMTP id ffacd0b85a97d-4d1ead4ec03mr12947966f8f.42.1796505589728;
        Sat, 05 Dec 2026 13:19:49 -0800 (PST)
Received: from 164-37-236-41.. ([164.37.236.41])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e0b0c9bsm13423061f8f.3.2026.12.05.13.19.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 13:19:49 -0800 (PST)
From: =?UTF-8?q?Mehmet=20R=C4=B1fat=20=C3=96zkal?= <mehmetozkal12@gmail.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf 1/2] libbpf: Fix elf_resolve_syms_offsets() for binaries without .symtab
Date: Sun,  6 Dec 2026 00:19:38 +0300
Message-ID: <20261205211943.859833-2-mehmetozkal12@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205211943.859833-1-mehmetozkal12@gmail.com>
References: <20261205211943.859833-1-mehmetozkal12@gmail.com>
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

elf_resolve_syms_offsets() looks up the symbols in .dynsym and then in
.symtab, and skips a table the binary does not have. When .symtab is
missing, as in stripped binaries and in the shared libraries most
distributions ship, the -ENOENT that elf_sym_iter_new() returns for it is
left in err. If every symbol was already found in .dynsym, the function
then frees the offsets and returns -ENOENT anyway.

As a result, bpf_program__attach_uprobe_multi() with opts->syms fails on
such binaries, while attaching the same functions one at a time with
bpf_program__attach_uprobe_opts() works. For example, attaching to
getppid() in Ubuntu 24.04's libc.so.6, which has no .symtab, fails with
-ENOENT.

Clear err when a table is missing; the cnt_done check after the loop
already reports symbols that were not found.

The fix was written with the help of Claude Code, an AI coding
assistant, and reviewed and tested by the author: attaching a
uprobe_multi to getppid() in libc.so.6 by symbol fails with -ENOENT
before this patch and works after it, and the selftest in the next
patch fails before it and passes after it.

Fixes: 7ace84c68929 ("libbpf: Add elf_resolve_syms_offsets function")
Closes: https://github.com/libbpf/libbpf/issues/953
Signed-off-by: Mehmet Rıfat Özkal <mehmetozkal12@gmail.com>
---
 tools/lib/bpf/elf.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/tools/lib/bpf/elf.c b/tools/lib/bpf/elf.c
index 700c3911a..a1fb64e7c 100644
--- a/tools/lib/bpf/elf.c
+++ b/tools/lib/bpf/elf.c
@@ -438,8 +438,11 @@ int elf_resolve_syms_offsets(const char *binary_path, int cnt,
 		struct elf_sym *sym;
 
 		err = elf_sym_iter_new(&iter, elf_fd.elf, binary_path, sh_types[i], st_type);
-		if (err == -ENOENT)
+		if (err == -ENOENT) {
+			/* a missing table is fine, cnt_done decides below */
+			err = 0;
 			continue;
+		}
 		if (err)
 			goto out;
 
-- 
2.43.0

