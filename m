Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797994721;
	b=luDHP1AbIKb4MJp+JYkp4yiiLVMnhXV7IOfERBFDOH5hm+JSQQaOnKze/YXCqAKGjm/i
	 g1+1j4oSP7yIKeBNSTPKBlO9ofiu1Ohry14VsiWvoVH7vWQi/ePESG+8Pn3cWrUtDkuXI
	 0jc1P7YE262h+6qVjLO9olqMSwhDWYOc1kQOf5grlRhvyRcg+7KgwZ42R90RfUCPHtMGI
	 xQAanaSXLyUD0TjhvzAeoHSEMCp07XFRU8z3xzvYdaayz3nJD4qnYvTbUTmNkWSOxRnof
	 Javm4r6NhzJvQKZaeCn0BcUBGt6Zv/ax3rrCIr09eSESZz+UjWoSvedvULilujzxoUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994721;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XOpXR/HD93VE4lYsBt+nSCE55i1jy5cY0o25/dmNkNE=;
	b=s9tLSsTAbbUfEC9MRkYihOYs4LgyTerCRflympR+2PN0Lngwc8SC7Y1qb5GwhJx8J5QS
	 0XWJ8Ji4jBt++6ACh7CgtCFITTi3vJcTbdfef2yZvMS1t/tWxW3NU5r/YEft7NpSeVj+i
	 QyjpXxdYp5UJZpadYj8Fg/8nJ76pDwDaSHl5S1i4kWkyzQhXqVd9GSvP6a9HZfirI90rU
	 XflB12UN62e+un4sHt4ltSe4iw+rHwaGttJ7uYX5PhHyVJpEt1/o0cF74fAg9wwC4bvxi
	 blyMvwKGpROD2Mx4ytz6iK/QhPep5VdxaXAWFOOOLAU5G4SptTc2w3JVnc7zke6i7Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WXCxSV57;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B71B2606A31A
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 02:58:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B71B2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WXCxSV57
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f7470ce351so13694035ad.1
        for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 18:58:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797994720; x=1798599520; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XOpXR/HD93VE4lYsBt+nSCE55i1jy5cY0o25/dmNkNE=;
        b=WXCxSV57W4OWyx0Z/+Kyq46F8YIkwXhS+kNEYZZtedSBgtz/wNGf62osW509t6J/aW
         JFKpZLr7W9tdWL3DKiLmJV1lJd92oJFtWNOODjUWdD9ucDoaSynLD4opkaJ8sL2IN2gW
         xgpqAghCkndBN+vSLIZrIBrtQsV4sckZo1FHZI8GHmSDYkY7/F5zraQXVUMzoCZHmc5Q
         WrrO2lqzelGaBIepz4OnlAJprqm49lAfuD73Fg2bL2LbIxz4gqCLIGcvpw492OxjrIF3
         U49DlxpOFQtNVecFxeYch7Q/EkHwWfi2AoHt/x8AMnVZFa0k6L+mOUS0eN0umi2qaJ3e
         cf8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994720; x=1798599520;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XOpXR/HD93VE4lYsBt+nSCE55i1jy5cY0o25/dmNkNE=;
        b=AHXkZt+fShQZLSV5K0aZ0i/ZEBT5q51CC41UtZF6d80tZVW/YpykRY9sQt31qGNxtb
         FUFh/tOC4yZTdpYinS4/lrTjIEC0T/1hQEzIzR+oPBkiNeRLQwTbEJJ9Oga03oaLcqFo
         TGEqvzR8OXGkSuWTpN8HAS1sFcs3Mji+oqQkGCOaQogD3EKnDzDDw14Tpj28VmZMJDQV
         UPrIBjirPkzGQR24CB9AR8pFXBRS4r9c12wjjMiQr51M13LtplQr+6OdmVQ20vQYUE2E
         GaeY/nPBGqHX69kIs+ZE9zByzNnCDSd+3IDAvfk+dyhyhfbgfjattLiWlSk1QNdUC11J
         ZYYw==
X-Gm-Message-State: AB4q+uFNyXTgCKN28WlaFelQZUnvIbaObLfGQFJRGSC4DCFlQqswjTTz
	PeTG+0Kb18Zhmtd9yOPyhKeogsbPt7qo2/qfoN54foKYo3Pq844F/nQhXiMG0w==
X-Gm-Gg: AZFdTZeABW4Ok2xoHM7Bz5dO2NmYGVyTQ7OlzxKBNwIndpIklX1D86XGgJWW0qGGNlq
	5qTnq9izt/rxPFGmBHpIS0V5eohZlz7t1Awbbtno6NFZ4cUesUHS6xXYj8aHH2myGB30H+3YFnA
	e2bqhrZuic5FzOzwwqnZnKeGrneBYWYQEYYDXRzAsylqA72gnZjZAGhya+g5Fm8JpgfhiX1lkBj
	5vOPxZVmcx08fbUZWd29y5ddpkK3ixZYH5t2kOubF+VngMt3al0s/m4IddIqoy6uGCA58r+mH5J
	cVWwPxasNWlvUCXvJTtBAxMQejyrThTzpiirWTbTHJ7kRGKCNHTc1YsHxtYDuw3IVUeS997ftqL
	NUos3Cwm1azqst835iPAAGTACIgDhofdq8w39L9U5sisjEpmyLWnSxzvKzN7+7Xqpj1ORYNhGUK
	rY/lPsFeH79MKJNT7SJr2JE3nzs/tQTf5936lG1N/DkPDPDJ14sqQK8LQiy8vrIdUsUx7aoePSV
	IdWA38n05iYbPhgpFbqsP0bDIWGX6/l/cETb290PTfkDtHuqJHUk4HS9p7FYf5PaGNyPXutVztO
	9jjDwEfxKOsbDaw77bNEdOang5lBcjwo77Q5O/hOXfYZ9k33T4vSk/DpbEoQ50am1XXzB/dOR6c
	QvUseLS44R3Zru26L3GCanCYDtD0ea+AIl+qeLWsKJ/KQLYsBRobcJ9noDN+wwLQAUM90r5JnDr
	4OBWw9XVt8iSeRMvO+aI4=
X-Received: by 2002:a17:902:fdae:b0:2f7:294a:5f9 with SMTP id d9443c01a7336-2f77233b372mr38162955ad.27.1797994719742;
        Tue, 22 Dec 2026 18:58:39 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.255])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7610e4ff8sm37317615ad.31.2026.12.22.18.58.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 18:58:39 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [PATCH bpf v2] bpf: Fix scratch buffer cursor overflow in bpf_bprintf_prepare()
Date: Wed, 23 Dec 2026 02:58:37 +0000
Message-ID: <20261223025837.4159738-1-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.1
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

From: Luxiao Xu <rakukuip@gmail.com>

bpf_bprintf_prepare() formats %pB and IP addresses into bin_args[] with
snprintf() and advances tmp_buf by the return value. That is the length of
the whole string, not the number of bytes stored. When the string doesn't
fit, tmp_buf moves past tmp_buf_end.

The remaining space is then negative, but it's used as size_t. The next
arguments trigger WARN_ON_ONCE(size > INT_MAX) in vsnprintf() or are
written past bin_args[] into buf[] of the same struct bpf_bprintf_buffers.

With CONFIG_KALLSYMS_LINEINFO=y %pB also prints file:line, so an ordinary
stack trace may not fit.

Return -ENOSPC when the string doesn't fit. That includes the last
argument, which used to be silently truncated.

Remove the check for the size of the raw IP address, since the raw address
is not stored in bin_args[]. Make the sizes int, so that the remaining
space is compared as signed.

Fixes: 48cac3f4a96d ("bpf: Implement formatted output helpers with bstr_printf")
Reported-by: Ibrahim Zein <zeroxjacks@gmail.com>
Closes: https://lore.kernel.org/bpf/20260319124901.9207-1-zeroxjacks@gmail.com/
Closes: https://lore.kernel.org/bpf/20260619211930.5AFC51F000E9@smtp.kernel.org/
Reported-by: VEGA <vega@nebusec.ai>
Signed-off-by: Luxiao Xu <rakukuip@gmail.com>
Signed-off-by: Ren Wei <weir@nebusec.ai>
Co-developed-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
v1 -> v2:
- Remove the check for the size of the raw IP address.
- Make the sizes int instead of casting them.
- Correct the commit log and the link to the report. Credit Ibrahim.
- Leave out the selftest patch.

v1: https://lore.kernel.org/bpf/4b2d82631c485580b1f31da9bf9c7cccdf2626e4.1794974103.git.rakukuip@gmail.com/

 kernel/bpf/helpers.c | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index b35b37ca09f0..811efb6d2a51 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -865,7 +865,7 @@ int bpf_bprintf_prepare(const char *fmt, u32 fmt_size, const u64 *raw_args,
 	char *unsafe_ptr = NULL, *tmp_buf = NULL, *tmp_buf_end;
 	const char *fmt_end;
 	struct bpf_bprintf_buffers *buffers = NULL;
-	size_t sizeof_cur_arg, sizeof_cur_ip;
+	int sizeof_cur_arg, sizeof_cur_ip;
 	int err, i, num_spec = 0;
 	u64 cur_arg;
 	char fmt_ptype, cur_ip[16], ip_spec[] = "%pXX";
@@ -966,6 +966,10 @@ int bpf_bprintf_prepare(const char *fmt, u32 fmt_size, const u64 *raw_args,
 						       (tmp_buf_end - tmp_buf),
 						       "%pB",
 						       (void *)(long)raw_args[num_spec]);
+					if (err >= tmp_buf_end - tmp_buf) {
+						err = -ENOSPC;
+						goto out;
+					}
 					tmp_buf += (err + 1);
 				}
 
@@ -986,11 +990,6 @@ int bpf_bprintf_prepare(const char *fmt, u32 fmt_size, const u64 *raw_args,
 				goto nocopy_fmt;
 
 			sizeof_cur_ip = (fmt[i] == '4') ? 4 : 16;
-			if (tmp_buf_end - tmp_buf < sizeof_cur_ip) {
-				err = -ENOSPC;
-				goto out;
-			}
-
 			unsafe_ptr = (char *)(long)raw_args[num_spec];
 			err = copy_from_kernel_nofault(cur_ip, unsafe_ptr,
 						       sizeof_cur_ip);
@@ -1005,6 +1004,10 @@ int bpf_bprintf_prepare(const char *fmt, u32 fmt_size, const u64 *raw_args,
 			ip_spec[3] = fmt[i];
 			err = snprintf(tmp_buf, tmp_buf_end - tmp_buf,
 				       ip_spec, &cur_ip);
+			if (err >= tmp_buf_end - tmp_buf) {
+				err = -ENOSPC;
+				goto out;
+			}
 
 			tmp_buf += err + 1;
 			num_spec++;

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
