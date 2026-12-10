Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874488;
	b=o9HglJfFtRnVkQ5/y5zUXLRqZeej2Anyrqdc6TGPQX2JGRos3k9ayasROfIDvyU2v8Mw
	 o84yEmt2fLJ09qU1P6rfDb4g8rmjst4ihF2RaK7l6VPygte7IEpG5yH3NvJTpyLffHu8W
	 tx0jxk3pDm1mBNDOZ3HlQwCRQQi/43p+lx5fndxTO1ikpUgbY1gWgF0xqqGLjxaEi1SuA
	 /xA5sV67tSfYLqaCIuZ68DJR0GGOFWOCiTgOZmPdbY1zQaY9VD3zt1Uobrb5tF+zDWF8N
	 bMJ3QArQ7iU6/OJtk+Vcif/7zDis23iR6iGAg/XSMtnkYwbgBrc71Y02Y/jhLFClumg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d06cD8wTiraVZNZSmVWnmM3hsy/B9s0aKBk3MBm6aRM=;
	b=i1ZDs5b6VpJE9GBWi9IE4f859vdHDjUql/ibbNQEPi6m6VWx9HUgOJcd5dOa9B6SFOy5
	 J+mrq60ns0MXWIb4ACHUJnA3m8Byl/klgev1fNnMm7hSZp2xFXpt09fJIi40Vx0oaxFMv
	 uyK/Je1H3VVNMjka6RlKC2GabxK1CyGWxiLRToX/j1V/jCEZcG0GUdjsQtHr2fC8Xc8rT
	 QPLNr2gMpo8iYudmx0Q0vvZ0HhYn/j/YWSQUvFzNoQ7IJZk2NO3CIjufdMvdl1ytmDdlm
	 Houy59nMJ2KooJ5CkanDTg3GjEnu8hfiav8pCyi5oOs/trmHwhvrDaoIVGJsXyd4H6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UM1onJdy;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A2BD606A31A
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 03:48:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A2BD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UM1onJdy
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e292a53ff5so97104b3a.0
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 19:48:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796874488; x=1797479288; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d06cD8wTiraVZNZSmVWnmM3hsy/B9s0aKBk3MBm6aRM=;
        b=UM1onJdyJH4bmye9nf5hrixft4F0UGP9OXnch97iVy0m1dNE+Im1nJKG6KLKiXeyfq
         /++7Q8XUebw3asxYspDDmDeUL+NYFF8gvgrs6KFcSipA5jzKcXttgwMfGIOArgQp0fi7
         1g1k50HaEHxC1cL/6Fk7sa/Z1tUwYsYT9P9iSZKNX2PqAJGcgJ7yCxus4rZ8yUP329Xm
         Q3vXVSHCvLWFNzXxtFGqyrARQuOFs90WtKIohsLCOfpFIhylgdMcg4zMma+E0AtFhDIf
         FIgMdvLnx9IoG4RniU51kNxI84t86rMhlwn1WLbHwlbmjQkRnzLofxg44IvBbsV/5kQs
         I1HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796874488; x=1797479288;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d06cD8wTiraVZNZSmVWnmM3hsy/B9s0aKBk3MBm6aRM=;
        b=hUdrpslbKoTyAUA8i5nPJlOj+q7+WpQ2fn+Q+p9Xe0MjNe6rL2ChlYx7KJXa6qx/kh
         Ck3yHWtH09XM6+3tDO6Ma4xDUiZeSjKQHUg8KONUzAFkYy3x9HzIails5Sg8I+508fKq
         8SBTUWdkcyHqKz+0pfGYyoaWK8cdNVvdb786vuguruaMKFCpkFiqR8EIsTzTqAqLKu+p
         tMsRxa6tq7QqUbFZJBUexWa+I9Q1UJHBn0L8/OdxXk4gKNfVS78fnRRpM2i02UzAJ2OP
         gqL+OpXOuOpDp/2+qaETTewFie4qoj1Yit5hWv6J4WphZywyBnBZ2SSlzMLmXTefg5sa
         YQ2Q==
X-Forwarded-Encrypted: i=1; AL+hErEfSqXoIXhzjMLGZBCNZtUyee0cRs0fC+PpvhsBYLiLgnL5yDAD2mdX8YfuY6QOkH4QfOU=@vger.kernel.org
X-Gm-Message-State: AB4q+uENwvP7Mn6JAr6ptV+GxHh/rfU7OPcsXV4OczzvD/lNL/pJsT2/
	MuR58D55NnH4aiwdoG3TFHt49OV7MuLF49/iX8ljtMyDPzlT+n02Hqsa
X-Gm-Gg: AZFdTZeq9530uU6VqhDOTVPEXe3FtyRG3gLNWtQwpgJ/jE/WTl+uBjkZhr51PDcJoF2
	biBR1ENzkDOGqdQwpcGtTT3JYliJSMCDRArPXkX3rk6KlGrjPIqvQH67rLEyyI/8TZAYjnIUaCT
	nYtod75sva5GgMo6V9nF+rN0IzxfWUYRdNVzQqMsw03Ttn1nG0m0zIORMmHFQUaHz3ejrxRlp/U
	J0Dy+PtJhFOZoTc8vjJUsszqxFoaKzesgzH3sv/gnSZBEh02QosNx5zhS9jm9+hfsPnnYZgw6Ql
	pZ4UViOavy6tMQcErkyin7qU8OSxUgN2/Y8FxLppIsz9quVfWHxOwTArnRERFdLJURW5KhPuYSr
	GkI5FLqIfeCZ7HJ1ans5hn9NRL8YCi8JYIchucm12Tupf/Prl/Ag+zDzoJtahBfsuFWOllSqk3J
	rvp3oVvW9sfMWOTZ5i+dnaQJ5wH19LytmzQwXH0dMuPsdEWU5QQKOqVa86tueJBa7OV+9tmrqUu
	46id/A8WN66ljIO1aFSYWDIkA298md7VxFtA7VgP6gjqwpGwmakhaqO7374NLt0lDggAz47WAZK
	dX16EQCe4Y2UECPAegm2jv209RPvslRWoCVBT6c+XdEDm+yL9YfiZ/Iubr1aQ1pKPRHCjDWCnFj
	SaR0ke8I6lHctR3LB/MLXkEW24gw9jtwMTaEyxA==
X-Received: by 2002:a17:90b:5190:b0:3b0:a511:fb75 with SMTP id 98e67ed59e1d1-3b86f726d4amr4763637a91.40.1796874487713;
        Wed, 09 Dec 2026 19:48:07 -0800 (PST)
Received: from secrnd-cstp.tailb7f510.ts.net ([125.131.91.97])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f95d684sm781591a91.2.2026.12.09.19.48.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:48:07 -0800 (PST)
From: Sanghyun Park <sanghyun.park.cnu@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>
Cc: Sanghyun Park <sanghyun.park.cnu@gmail.com>,
	Daniel Borkmann <daniel@iogearbox.net>,
	bpf@vger.kernel.org,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	"David S. Miller" <davem@davemloft.net>,
	Cong Wang <cong.wang@bytedance.com>,
	Qitao Xu <qitao.xu@bytedance.com>
Subject: Re: [PATCH bpf-next] bpf: Do not trust the skb of tp_btf/qdisc_enqueue
Date: Thu, 10 Dec 2026 12:47:36 +0900
Message-ID: <20261210034736.2980695-2-sanghyun.park.cnu@gmail.com>
X-Mailer: git-send-email 2.48.1
In-Reply-To: <DNGI4R53FFM2.1BMZJM7HYMONU@gmail.com>
References: 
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

Thanks for the review. 

> Pls fix other tracepoints and the comment in one patch.

I will send a v2 with the suggested changes shortly.
