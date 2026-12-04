Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796419816;
	b=XXBa5J2hbGXhuStK47uvxLZJXSjqS82419EEKWJAqFw4/mEpKvG6C+6OFJBYlEqUJ9en
	 ivZ5lJzeQvb+1cZmFwZfab6a19rjwqKGOKTyt7sc8bBVsy3DIzv6ZapDjQKcY9V5rvpym
	 lc7r5bw7nALMU/c/S7y3OkXBGrmrmjPSw8rN63LH3WEpocaMihP7UXoNb8H5S8TPXIrat
	 pDe7Wz0VUyJeNSAT/PlsctL8a3l1mgpDBJg6vV7e1S1QAdbZLpO2XMUUKc6ZNEvtH1Yiv
	 XNFXXjcvJDc6CpmVW+WvPvaykEYiKPOd0a7ThzbPP70S7rUcw0DLifBKJqA4D8bIjvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419816;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=bM9tLLtJHYIObkdfipGYiZ75VcZHq5z7QJVd8DuGMsk=;
	b=fOlYYXTDAH1q3e6YkOmyWGIJls3UMEisNW5xj/042+gZKzOIgss3hdeg7zsgQFQa2qZn
	 WMxnPojA3rd1617VXxRaHLWwrjyxd8QgcIad+30Z9QysNHariqirLx4nl70CIgrXp6bzh
	 x8V9evHDcccw+CdXDUVdapBDVF0zErv+QUfWhlGmX3UGVx7G9P+EXZhkcprzhfQslf4bp
	 J2JLevI1no3lHTdZbk0TOtqMhGAc+MhdOLNJZmphC+sHQS93p/OP/KkJlOG09lk4JszGz
	 AcyHX9BGBKhnxiyzUhB6dHw3dTW0McFJb+Q5Af7wA9Uly8MJe9NeqGbnInMreqZzIow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h2UbVWqw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96E76606A32F
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 21:30:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h2UbVWqw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 490441F00936;
	Fri,  4 Dec 2026 21:30:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796419816;
	bh=bM9tLLtJHYIObkdfipGYiZ75VcZHq5z7QJVd8DuGMsk=;
	h=From:To:Cc:Subject:Date;
	b=h2UbVWqwtmo/wyXK9LNcXppBWA6AasxTxxSulKYLv5GcWapz0zfhXPO1YTt8h69/F
	 iKjs7fM3ZsuCRA1LY4pMuiGMxH80MnphmVnlrc7Oe36pTdPlnp2NGdQMWtyS1pWxb9
	 eYtIvmne/j2nlxfuPBnlzJDfazfqf8NE2OyUJzgHUARuDutNSMnCvmxNLuDVM/JnY5
	 LfBTLPOjNaxbBIzm/gw+CsrBp7XnWSW8eSy5OyF7RLlveuEJ7x+4IiH6Ud3FiYDvqZ
	 dGSpNsVnFtSmyqnosphYnkM4nNOA3Lak4fWU+uVOWoA5pbc9rfbUwAJJJncu4wAg2B
	 HZFLFBTsTAuWA==
From: Thorsten Blum <blum@kernel.org>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>
Cc: Thorsten Blum <blum@kernel.org>,
	bpf@vger.kernel.org
Subject: [PATCH bpf-next v2] bpf: Use isdigit() in bpf_bprintf_prepare()
Date: Fri,  4 Dec 2026 22:30:08 +0100
Message-ID: <20261204213007.75373-2-blum@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=952; i=blum@kernel.org; h=from:subject; bh=Kr9DEe74xpoly29HcbvUYMNBSr/VBD5uM3dGY46Kh94=; b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNnCBvc7Ta9l5k6JFFoaN6NSi+HQGbHrKomZO3c6tKdz7 lo/dVJ8RykLgxgXg6yYIsuDWT9m+JbWVG4yidgJM4eVCWQIAxenAExkmifD/zzXlYW+U+avjWB+ ++/2oj9Llq//Fzst+fWkYncXxuWHpzxmZFjOqOSyqPysmVbiorRtebJ6vK+4bpvMvHdNqO/alQY ZKUYA
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit

Use isdigit() to skip the width digits and drop the extra if check since
the preceding loop already skips leading zeroes.

Signed-off-by: Thorsten Blum <blum@kernel.org>
---
Changes in v2:
- Drop the redundant if check (Alexei)
- v1: https://lore.kernel.org/r/20261121005306.942603-2-blum@kernel.org/

 kernel/bpf/helpers.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index cebf9d8dfe36..a7a507482e6f 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -926,11 +926,8 @@ int bpf_bprintf_prepare(const char *fmt, u32 fmt_size, const u64 *raw_args,
 		while (fmt[i] == '0' || fmt[i] == '+'  || fmt[i] == '-' ||
 		       fmt[i] == ' ')
 			i++;
-		if (fmt[i] >= '1' && fmt[i] <= '9') {
+		while (isdigit(fmt[i]))
 			i++;
-			while (fmt[i] >= '0' && fmt[i] <= '9')
-				i++;
-		}
 
 		if (fmt[i] == 'p') {
 			sizeof_cur_arg = sizeof(long);
