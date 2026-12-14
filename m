Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797215508;
	b=LeLepmred9ZWMduu6AqAFUDhtFnjFdHaW0UAaKEagicpthlPy8luvaAP5APmR103kWgl
	 F+Tdchf+O2pdfe6N0+Yt+nZtF2hwRISI2NEkcnVl6oMGJ8IKqXAKJ4z8f138HqkJSfhdN
	 ULfe0TDqCObUJetFU1cyJxYJpya1f84VZrbyevz7gQLqCewxnx1H/VvDuDYp9DyLdw0YX
	 2xsDxz9ZcnIaDGNb7dPKIUsrjHJsYya3cQK23IbMHPIO6akO0q3GgqKcWGG/DGvWd1kMM
	 HyJHCA5aKE7A/Z69VlOpG4lyVndkyT3H+K4DtedKUDj0fvBkiMEoTdBs6jVWV1lt7ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797215508;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=0rvj1xkEzuWwS2BK1obqcmVMsc3HKaJdzycwunD3Itg=;
	b=IRgr/BtvYil1P0qlbzHBbNj/ifgDh10DcniWxky/DZOW//ADN6IkzzmB0l/asouzRGqr
	 aIQamKFDxJCYNyEO9qQgFtch937BbOGdWGoCVSVE8o7sBJcleoZlmFktKkjvehVDvLNqw
	 tC87BAnYJAiPsJ4h3iu8x8sgs6M32QCTJuo1RbRWlCk8jjszRUzLshV6zi6C0zqav6f+j
	 Bakg8m9xT6sAtY1IQiFYsk4ptIcIsv6m3VlGS1Aw8M8ZxMl1bA99O45ETkXZKb1h7V3IV
	 YZWbXRMjt1l6VH9gBJu4f6AiD0gRacyz1GWwRc79Ae5tIm/+0tyzy34Ri0WGFGaPzQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=WrL67WWU;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E643E606A31D
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 02:31:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E643E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=WrL67WWU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=0r
	vj1xkEzuWwS2BK1obqcmVMsc3HKaJdzycwunD3Itg=; b=WrL67WWUfba3r8P8DF
	+D5u+y4iak3OsGV8JtKx9oInArwfWHngyK7YYhoR/qYJDC+/ggWZssMQ39KcT2Vf
	5H4N1EJ1a5qaO/OATtm7EW5gXcmcf3dfjlruUV+j4H60wVLcLVsszvDulm2L1muK
	SVox5Qqi6Ob09qJh4pOp9rn5E=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wDnD1_vVB9rraQoOg--.3879S2;
	Mon, 14 Dec 2026 10:31:12 +0800 (CST)
From: Rongguang Wei <clementwei90@163.com>
To: bpf@vger.kernel.org
Cc: alexei.starovoitov@gmail.com,
	andrii@kernel.org,
	daniel@iogearbox.net,
	john.fastabend@gmail.com,
	Rongguang Wei <weirongguang@kylinos.cn>
Subject: [PATCH net-next v1] bpf: unexport sk_attach_filter() and sk_detach_filter()
Date: Mon, 14 Dec 2026 10:31:06 +0800
Message-Id: <20261214023106.57225-1-clementwei90@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wDnD1_vVB9rraQoOg--.3879S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrtw1UAr4rur1UAF17Xw4UCFg_yoWkCrb_Cr
	WrKr17Gw1xur1fCay3uay3WFyYy39YyF4fGrnFvr9xJ348Kr4kKFykJryDX34xGwna9rW3
	ArnYyF1Utws7WjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUbg_-tUUUUU==
X-CM-SenderInfo: 5fohzv5qwzvxizq6il2tof0z/xtbC-hDzX2sfVPCD7AAA39

From: Rongguang Wei <weirongguang@kylinos.cn>

tun was the only module user of the two helpers. After commit
615814dda475 ("tun: keep the socket filter on the device") the only
callers left are SO_ATTACH_FILTER and SO_DETACH_FILTER in
net/core/sock.c, which is built in, so the exports are unused.

Suggested-by: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Signed-off-by: Rongguang Wei <weirongguang@kylinos.cn>
---
 net/core/filter.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/net/core/filter.c b/net/core/filter.c
index 4e1e1b71049c..e401065da910 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -1566,7 +1566,6 @@ int sk_attach_filter(struct sock_fprog *fprog, struct sock *sk)
 
 	return 0;
 }
-EXPORT_SYMBOL_GPL(sk_attach_filter);
 
 int sk_reuseport_attach_filter(struct sock_fprog *fprog, struct sock *sk)
 {
@@ -11795,7 +11794,6 @@ int sk_detach_filter(struct sock *sk)
 
 	return ret;
 }
-EXPORT_SYMBOL_GPL(sk_detach_filter);
 
 int sk_get_filter(struct sock *sk, sockptr_t optval, unsigned int len)
 {
-- 
2.43.0


No virus found
		Checked by Hillstone Network AntiVirus

