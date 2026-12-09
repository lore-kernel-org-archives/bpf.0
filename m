Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812339;
	b=eu2zNutogssIfHFfHjqt+Bn4/QRWAyQoxbj0fI292igqIy4HmRyjyTuaqjUIdEYDaP9q
	 S4DTuTEDGQKfwCR7Dl2FIQdhtnx5NDsUJg5Di2GEjwwX4OF+h5ucQktirS5Xbn8oL5jmJ
	 YkinsfjMM15HCmuQZ8LjuYp4TPMOEL5QJRXrp27OzDz8d1wLJjqVC3+lW0OKU/J6BGtBY
	 YCeiAdel0SIuBdlx1BTZ6plS3dpx9R/dZwfkj+u9abRgkKErSao6cnVu2dsywQoXlh2bd
	 KXKUsI/AySd2vgjvoMAg+bgEoBPeOmAsaRnKFRxhx8i7VSzWXprZAUmpVsrPRkdfV3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812339;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=OwypfBNHFNnIhB2kadoMclhfp9s86YoDhhiXTRx7/3o=;
	b=andRL0z0qd5ua9fL1T7fT6VwGVBb/37SC8kUvLJy9i1SE/1FGfTxtr3Pyhj/KKEeU3AW
	 Q4fNejrKxPJXAZSkLT7bVKuVzfL0YeEoV5jaBtuYoHBuoZ0QhiClQ2Khszqg2tZY0Rf+y
	 N9+wMEkmseUft3MYfG3XY+SE6KmoUuZfxIx1WDClC6UIE/vJS0pjnTKQGEn10+MdaaURO
	 hZZti/dG/fQ2N+FCX0HuRJgA5KlAFly3xzzOoxBW5sE91NtiLAjZ7YxjLflRkwV/L7ptU
	 O6/2OQ97eUCGE3zhbt/zG9Jc3XLnWPx0R+9rk6vSN6GqkdeOA9WzQlm1Gn7tz0UuDiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=pumputis.org;
	spf=pass smtp.mailfrom=pumputis.org;
	dkim=pass header.d=pumputis.org header.i=@pumputis.org header.a=rsa-sha256 header.s=fm1 header.b=xp7yt8TN;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=IBjlJ8iz;
	arc=none smtp.remote-ip=202.12.124.151
Received: from fout-b8-smtp.messagingengine.com (fout-b8-smtp.messagingengine.com [202.12.124.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BECB606A31D
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 10:32:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BECB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pumputis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pumputis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pumputis.org header.i=@pumputis.org header.a=rsa-sha256 header.s=fm1 header.b=xp7yt8TN;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=IBjlJ8iz
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfout.stl.internal (Postfix) with ESMTP id B1D001D000FE
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 05:32:18 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-10.internal (MEProxy); Wed, 09 Dec 2026 05:32:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pumputis.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1796812338; x=
	1796898738; bh=OwypfBNHFNnIhB2kadoMclhfp9s86YoDhhiXTRx7/3o=; b=x
	p7yt8TNDCmAW6MJk6lJ8RZEqAPxzQ1OMPxIKqx/qOqjAbQ2NRmcjvFjlIeSQNsbZ
	hwE4tD0v1ECkNT1ZjU5lCXD2pRaoELnN8f4NMk7FexTlGx5zlqs6kTg+rX86c5aW
	JpC0J8Ioi61XTj6fH0c58kUp4120WR1pbbYKsvL7UwPzY/NiUqy/OtFxXn9M64mf
	X6n02NB60i7h5xtG2Fj3+K/sh24ynHP5lUw1pesxpzh+lCkcgC+tty0BBNNc9ndb
	qU3zL7qE900sZQCKZ7vfjXnw2duiyZ3ba6OQ3HEMJ3ngyHRvHVdVaCc1ZCwmnWEF
	ustdiAsdw+jZ2Q4uI3FzA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796812338; x=1796898738; bh=O
	wypfBNHFNnIhB2kadoMclhfp9s86YoDhhiXTRx7/3o=; b=IBjlJ8izVmzo3Abo8
	u8KptzbUdTSMOtkEOr67jjI98ABtm7j7HC65fYWYTSeYcQv6CwI9rLd0XZ06UMuj
	wUD19Uhv3D4a9CSX2l/VEXiEoa4A5inQTsW25qMTuM3FylymCUtuMR2raNhbUSLy
	/NlHa3Wud4qUwa4C9WcYfSqGMMUBa9HzabApactqZbFXSM9cO9WwBZ3zXeBIS/T6
	oKs+ghbk/zGWWSnkiYKTMfIwgN+1FP7tZXQmOFLvv8ix0HAXDbzwnar6RdvTbBpJ
	TPIRRD0mhh77EDVtD4CpsmNZDgyejKBfdRhkRrztza92XRkio0dFfPGTGxr6gviJ
	N4J9Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pumputis.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796812338; d=pumputis.org;
	mf=PG1hcnR5bmFzQHB1bXB1dGlzLm9yZz4=;
	rt=PGJwZkB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:INzs4JrOIdNwYH7lh8RMH2gj73caGTuCzA5/Ly5xpTzDi+3
	Mw3EBHNNv676pB4MbbExPSWKgxsW7ITqq52IcOdJ2zkh96ERZiQO+ZyrKV09QRmy
	Sj98uG3lX/5QJr+G+zvIgs9hlWXJrIk84X68RaYChwVaD+yOodTesmFlpW8BvkCP
	H6qKDN8GW78GPKP5zZ4Bw0yBcEZIycZFWVWAdd80NURtCFINwRDNOpM/ou31FSWR
	RQ+0u4NAWvjfadYcbChwMmCuAEkoAU3KRxw2aI0kCXYkrIuA+m4DWFLJqQvVMulI
	Uny3H1ImFBDddo5JkFqoCmn+IAzVufkNTii/t7g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:BDKvBLHx7t/HwC+Z54K0L6oKnMVz5jYDex0CA8oERwg=:b7qCxCvDFOqU4CnI3f7ueAVV4SUO6LVX+Jeq9Rmg1bU=;
X-ME-Sender: <xms:Mi4Za4dsy_gzkRytc_AKr6EEVl3yBUruNqRoYbO_e0qJZjOEB_taTg>
    <xme:Mi4Za2Dqw41zd1H-ngzPIfi5JJUM2HIz-w-G9ODKzdXwypzubIsSuXTEIm_s72uMt
    cMmKdJHEamDqndPGSUDIdM0nyaskp1cKEIVwkfY2YALf-qcHjIj0x51>
X-ME-Received: <xmr:Mi4Za05Eznmp46rMLI-Dd3hvrrRywgelZd0luKslKdYYp_h8DvRi5M_VrMhRs5O9tkxK4pwzWzU>
X-ME-Proxy-Cause: dmFkZTGa2nbwS0CCGak45TaqnW4AbcGQsH4B8MSRoF/v8hQOjzvuwOBVbhLEEhWx1NPIOc
    NXdIPDgc+eRA+tUSIpO0OtnEZqzFwEzgZ8+Ur92dEG618wD+JzGWQOJdy0caWtBiG0skee
    UrqYrWMWh2lHpQLcFn6stsWlcJqX5BiSPNKbFDT6ci3/BGMTEUX+uxdnMfeABzsGijKuAU
    AxEkWCYEy6paqI+Q/LCx4e+BWhQV72n8L1/rxksB/haX85NpSHI9c14XSmFSFsfZGzQdaK
    wUJI2IC4rSe7hD5Nuim63DfaY84VTCO6jpuAW0ulNJV6nUBvHW7/4Si/EshYRPWWyqkSFj
    UXOIpX5pSBQB/cwE3vxsG7iC/N7rdC98xi37ay+qoVsPyIrZYN0Yb9BDCuKRGBSCLZyz/w
    fhWf4LzuX2vJ96c0bDJtenWwiWVlY3LA9IQrnyIcaMCQgMFoVC0oicxOij50ewAYBzflgz
    UlO1vZCZBjuHU2RAOCUVKw6dqb1ToAL+6AZb82Q+y0z5p8rf/y6kxtQgh4haubEUFXzgZF
    ULvXrX5ZqhpALLeMP0HwiCoydhNZQXSUB5sQsXAQmDRAGNTqP5pXok/MJ8l+Mq3mQCZzes
    TyKZcJ26eF2MLtxr+RtTabjCDDSShHgh4p52Jld5CVjfIiHBvRQVpRTwcbUQ
X-ME-Proxy: <xmx:Mi4Za3dmx_z5zDBsD41hyfn9RZvcLyD2KN50bH9vpU5gCcqfAi1ljQ>
    <xmx:Mi4ZayshNLVR27kak0-Pup5BjOFVUzGG3p83G_PwFvxgblhdomvoeQ>
    <xmx:Mi4Za_mSoQUyW_X_zUdYdljrreOuT6xvhvnTiyNV7PU3unZa7k-5hg>
    <xmx:Mi4Za9RX_MRbD3nN0NoIQoQGhuFfgluxLUlt8u-vBzFQrbPftt7WBA>
    <xmx:Mi4Za0Bp4UPw2DrcXBF0vbrQo0AwVn-2W6IpENGf4kCFHchWnUanirSP>
Feedback-ID: i1781490e:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 05:32:16 -0500 (EST)
From: Martynas Pumputis <martynas@pumputis.org>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	martin.lau@linux.dev,
	eddyz87@gmail.com,
	song@kernel.org,
	yonghong.song@linux.dev,
	john.fastabend@gmail.com,
	memxor@gmail.com,
	jolsa@kernel.org,
	Martynas Pumputis <martynas@pumputis.org>
Subject: [PATCH bpf-next 1/4] bpf: Allow BPF_PROG_GET_FD_BY_ID from syscall progs
Date: Wed,  9 Dec 2026 11:31:30 +0100
Message-ID: <20261209103133.599935-2-martynas@pumputis.org>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261209103133.599935-1-martynas@pumputis.org>
References: <20261209103133.599935-1-martynas@pumputis.org>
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

A syscall program can open a map by ID through bpf_sys_bpf(), but not a
program. A signed loader that finds the programs to attach to on its
own, needs a program fd to pass as attach_prog_fd when it loads a fentry
or fexit against one.

Signed-off-by: Martynas Pumputis <martynas@pumputis.org>
---
 kernel/bpf/syscall.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index b9cd3d50dee5..658b922cdf23 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -6931,6 +6931,7 @@ BPF_CALL_3(bpf_sys_bpf, int, cmd, union bpf_attr *, attr, u32, attr_size)
 	case BPF_MAP_UPDATE_ELEM:
 	case BPF_MAP_FREEZE:
 	case BPF_MAP_GET_FD_BY_ID:
+	case BPF_PROG_GET_FD_BY_ID:
 	case BPF_BTF_LOAD:
 	case BPF_LINK_CREATE:
 	case BPF_RAW_TRACEPOINT_OPEN:
-- 
2.43.0

