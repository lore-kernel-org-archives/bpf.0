Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269456;
	b=0Flx72LobTWt4UhIlYA9idhpy5tDpYnwRZoaj/2TRN35WABJtha5jk/E7Gwwc+Ypynip
	 l65QpMVGVuzcqUeH4pmrL7clurw9g/lVgrgNxrQbTqTH+D7K9W80oKYyVsD+k8JcdeEuk
	 EP9CayVOsifXIY9n8YaPRZ6kQoh9xzdlYn2ld6ibCB/P7dPVrPhNk2AhoFjEeAOnkjx/o
	 UmGLpFbftGAjzvMCrEJQjXooGoVyx95S8NdFwTmU9uZRyj1ZdIOF6nJxUZTCuSZ15rUZh
	 r9yQIKqRc1Z3B/ZyA+RtC6QrNaOyq7Sa1gOgzErYmHIi7t3beJ48P1Ihr2RUJJf08Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=sb1azQpr1q6o1NSjpdjznnMGXRIRoQNpp6NFvhGx00c=;
	b=nJayvL2Rudi6tXWx5JhihXNrqHjhckbGQnSAIKTbUH3QA/lKw7Fa5k8iKRybqTuH6Ibi
	 PAQOfQchYIC1Zu1lKJq5tCz9ly3mjHtnobQ+BkQ73R49b/dofXnvrizCbHdLaiPCLzqcj
	 3D4MgiVIGu2UchtzUMDKqV+Nvptgwm86eA9/NeMrRODt3My+p2EhM535i/LkugQly7gv0
	 UIoLyq18EUGTxkSx3lV5D1FyQRZ/mSdcYHFtx79K3DrubjySDwN/UmJWaTztcsIVZe2e3
	 uBuXXFPXUwsSyzVZYOkySdqGd7IqlNvOfnWxbwpJfPlMl3EDUtKBxNYXpZ38xlPUH6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fR4OULus;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 398C8606A32C
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 03:44:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 398C8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fR4OULus
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8d1aec63541so2937374b3a.3
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 19:44:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796269454; x=1796874254; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sb1azQpr1q6o1NSjpdjznnMGXRIRoQNpp6NFvhGx00c=;
        b=fR4OULusreYG3S0SnfYJs6KuJuEMtAARWPEW/B0jfvIWGdBh+bvUbqvqFAYk4C1FXe
         QDY0vuirC/CG3VrwBOiFlKoKNd7xxVKU63JygUaabxt4omfa7Gp/cqeXcvkLsBfvCtRg
         UbrxqXfLVRhoIcX1VKhsGrJ8O2VX2bbdD9VwZAi/js5oMgv5X4bIKE7ieCiWwpza6SaT
         faTbqrjg25C/7pCMGZqN3kmZU3D4ian4J0fKIKseVQHLpzMQzbI7cAe9EbRW26Z8AlYW
         szJ5ZmjDVO3799rTgLy28kQ7lXGDKadZOvodjTmENCTizDwjNtW30XfmodNAnnhkUSgl
         1U7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796269454; x=1796874254;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sb1azQpr1q6o1NSjpdjznnMGXRIRoQNpp6NFvhGx00c=;
        b=0XHSTOeHWJXh2t/w8prBmlDY91AjSPDFRzLEksuyfI8V+EVNUL55l9PLwGIyMoIHT6
         bNrz1/yoAaJJ1ELi5zOGWmFa2gXCzzH8jubuaunn0movubIB+ZMszGu6/j/Zl5Fzynrc
         3ZgFTS637PTnDPRraK0JOxh7nF0wLw0rJbP1CvZynPcFGGg0MmQWTG7D2OqTdocHT0MT
         6TkI2SG382PkUisJE/0Yt723xsEVoWGHqupaMEW+a5JOhd8j6ugL9P+xyFgYAjVkz7s2
         onYvX/igplXJtDZC58cJwYVXG9wsWLEq8l28X0aFphwHK8rqcG/1pCpEH+HSCBN2ScRG
         nUWQ==
X-Forwarded-Encrypted: i=1; AL+hErE2AU/wJ/obRPxfV5FZI5uut3pi9vDGASsDV6gmOc0Ch13HQZKcR4gb1hF7MsGzffSMq48=@vger.kernel.org
X-Gm-Message-State: APuU4Z87z86HjNDcj/bJ2XP0HcMicQ0Ok4Gnpw/lGsHzZ4ZOXhtvP5wM
	UfmuCfCHqoWd799rFCAkF8fZ32OsLXdEGIk1u9Yc747LS+5UV/hH3vK4
X-Gm-Gg: AZFdTZdXRTwOVpZt3MsKX7nBZG3tzU9XhAKvNnwRrQS4hKhszAQKkWjSh1ZG5J2Y5XC
	2sxqscnMn7YvlqypEFTr9722SoIfUrl5ciiDXrQR2kVlyPhnzld7I+5/yhEqMYrt4y8uQNI7RAh
	2rk2RAd2BJ7Zzcq4WgYl27GpQl7TmDKSNdOBy/k5/2BnfkYJiNHFh2jCepawy5d5AkUErZeATq8
	EfaTxlItbkJyYtosHikS7xLlWqgKwuCC7YdrC8LGs/Ev7XWyE9AkV/F30XPlT2nNaqH2g6bebVZ
	if4jFxtcTZ2w0EwgRcVE98iuY8hTkfWsRk5RcwBaqrThttp7RVCzVQQkEbTFjrs+CP8kg5Y9gdf
	WR97O4IdbJisPhGuT0KfMPW3pXEpZAyQHeIaRPMZjHf8YoBt+mRwBleVsp0nWYsG/RH9hx5dmLH
	72ksq0gwKuRFMrLsyFhdJlWiIadXIUe1Se+dlnTAJdE/PH23JPnnzwOS4FU3j++KNbBNLDxThLm
	uaUZc7Hdk22zXi4BNcvd4fKSQZ2SqeK/UC7rartX4YpCxafInsGx0/lIsgXIcTcMI5RXG7QlJDp
	V3NKgMTlpSL+C6aiHdtmt03yz58YLsAwa2uY5B09fFyX0DXUG8oTMMpu15No/VlJS2MxpLU723h
	sxSUoE6Kz7rEalJyh8qQXoP85znxqMS8j+lFPPueQwC0Ni2LJquG2Tpc=
X-Received: by 2002:a05:6a20:2f98:b0:3fa:43b:3b86 with SMTP id adf61e73a8af0-4014bc4a0c2mr44925142637.47.1796269453979;
        Wed, 02 Dec 2026 19:44:13 -0800 (PST)
Received: from localhost ([153.61.198.247])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873f16b41sm22900920b3a.56.2026.12.02.19.44.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 19:44:13 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 03:44:12 +0000
Message-Id: <DNASDMQJJZTS.3JOB8WIUNZKRX@gmail.com>
Cc: "Martin KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>,
 "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Kui-Feng Lee" <kuifeng@meta.com>,
 <stable@vger.kernel.org>
Subject: Re: [PATCH bpf] bpf: Skip same map struct_ops link updates
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Paul Moses" <p@1g4.org>, <bpf@vger.kernel.org>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>
In-Reply-To: <20261202053703.938201-1-p@1g4.org>
References: <20261202053703.938201-1-p@1g4.org>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, Dec 01, 2026 at 09:38 PM Paul Moses <p@1g4.org> wrote:
> Skip the callback when the maps are identical.

> @@ -1409,7 +1409,7 @@ static int bpf_struct_ops_map_link_update(struct bpf_link *link, struct bpf_map
>  	mutex_lock(&update_mutex);
>  	old_map = st_link->map;
>  	err = bpf_struct_ops_link_update_check(new_map, old_map, expected_old_map);
> -	if (err)
> +	if (err || new_map == old_map)
>  		goto err_out;

This changes sched_ext too.
bpf_scx_update() always returns -EOPNOTSUPP. The patch skips it.
BPF_LINK_UPDATE with the map that the link already has:

  struct_ops              bpf/master      with the patch
  ----------------------  --------------  --------------
  tcp_congestion_ops      0, broken list  0
  sched_ext_ops           -EOPNOTSUPP     0
  Qdisc_ops, hid_bpf_ops  -EOPNOTSUPP     -EOPNOTSUPP

sysrq-S disables the scheduler, but the link keeps the map.
User space gets 0 for a scheduler that doesn't run.

The bug is in tcp_update_congestion_control(). Fix it there.

diff --git a/net/ipv4/tcp_cong.c b/net/ipv4/tcp_cong.c
index e3f462f..5658f24 100644
--- a/net/ipv4/tcp_cong.c
+++ b/net/ipv4/tcp_cong.c
@@ -148,6 +148,9 @@ int tcp_update_congestion_control(struct tcp_congestion_ops *ca, struct tcp_cong
 	struct tcp_congestion_ops *existing;
 	int ret = 0;
 
+	if (ca == old_ca)
+		return 0;
+
 	ca->key = jhash(ca->name, sizeof(ca->name), strlen(ca->name));
 
 	spin_lock(&tcp_cong_list_lock);

pw-bot: cr
