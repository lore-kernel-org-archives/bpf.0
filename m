Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383691;
	b=WvYwyTgiRTHakwMwpEUQuY6xHH4+spvS3YdDTPwhwRjyzL8RhkYQL8RmoezybB5M0gDV
	 abrMiY4s53rp7OPvUS7hGVVs2xLhGtoa1gJ8xCilGkNiHUAlqZtqJTMjNcBi3sPDaiJx4
	 CMlqCc3KHRHkGAXvSgUH7Cfqe/7wPEqhsS2ZZmteBZDdarwVv4ySH+MrlWy/0x8imd6iT
	 FKLvZtvxjLs2i/3zhBKPCOPILd+WP/fV+tstU5Qb5NL1+bnwqi//Zn2X3FJBKwunkpk+p
	 HCv1fy6u7XGVKOG7cEG1kWthfawSsKyuy9050PoCZyEmmp79h3krB+G0QS3J5BxNzUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383691;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=zicfjTN6wSsKCrSBSMo0tejMD6bsRaiyxQZuBh48XoU=;
	b=Fgp1F/KdT6DBq2t6xmTDJegX3zobz9MzjBa+kAG2GlD6hES1xW7WNKx36pT17a2EoOkk
	 4mz612UTnUyuvH11WWdc/olpTNPVl2s29DXVkfujyWF0quL73JkEp8THH3u16YASbQrRx
	 D5sMxrm8FzXDJIvZqZlx1wEa2b8SGD3naMDhtRymnKmuVp9qbK0b5QOgT+d6eSmM7ZmJY
	 K/xhPkKzp63DnhVSHmMuX3A0x1Ak2E3l+aemibW+QqvOsySl1F1qSRE5bykOpdptXxonW
	 AqxoFUP3PMK5rkNnJL5Q9XYX37HFTwiSGxiJd9wymyGTpH3a4uXDHwIoi/JRgASxjdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38D4A606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 01:14:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38D4A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-949dcf80821so128152485a.0
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 17:14:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383690; x=1797988490;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zicfjTN6wSsKCrSBSMo0tejMD6bsRaiyxQZuBh48XoU=;
        b=ZA3177Ipy7IGQcSke1HktQXlhgRPAtbywnrDPNgQ9umeRoLWIxIRPFA6+J68TGEJC4
         TB3ScqMOXiErW0bC9TR2o2kjnQUr79dgpH7tQCs+FbTCjAqmik5YfGGrmnlurWFO1K0e
         qaVzJtiSgBt5Ti+9OPK4hFDUOahD8o/+eXd4zSKbKL7L2m6E/AVmm4Vb+rm4/17DLWk+
         1+DhJxzS8RpKMk3VfqizAzqqlPVn65vMc7qHbq5ZusQFld+Z/tpvrLeruaTBI5lN8PvI
         Z5lQh9ff7aluHuO5VegM0QomU/U+OpkqTiBY389f/EopHT0eMgrvFwcMO6b/zR2waHZs
         4pWQ==
X-Gm-Message-State: AB4q+uGzm0Bn7cbVinNM3zTIPb0UsYllkqg3bqIh3AsfidC/KhLqF1eh
	TOuYT+9wqiau8zRHwDxN4kUCXcj/mUScDILYv0CMIxHoq9q6xRxpuFJY
X-Gm-Gg: AZFdTZft/U4DVjP7jALlhsnyVM2be0XTE2D/RG/zS+14M4EEvlSYi/tXYDPyjB0xXo6
	yyS6+JD7YQ9oAcadWNv3mBShIZQfxlJrSGVP2hjmx6huRJZyECzbeanaPbCQLALpQGsGLj5oV19
	ZV4weu3YOJ//qjAPGO8Z68qvTUUSbrzsdGgd1zCN79128ToWaZo/1quO03EgMFiTzCrBT9FBNRV
	z+yGWIgHouoFzmkxWs18OCSt8jCKXBrEv2CBL4gtPlmdpX/4umRrz0jj7mdszoOt4gguSuRgG0Y
	z2dd1XdPiI0ldmP8kqxuiFXC5pzNwsJ8JRYQCqgJKAja4bZjXa9P9HsIBEpxEneZ4FFDvLuP39r
	boyaacUIqWTRjXQDLQQDay76183rPimo9msXkmXwldN8rTkL5gm5lbUaZqkCdInWYLGO54AnZBr
	JLt+Sux8GKv6gKLINZNR7Ey/Ruc+ODhmX0LVvOkgnIYU0tJJLTBLFR7tFxeWH/DIRh1jy4n8DkJ
	HphN0gdXsbPiqeNkVf8jxJevRtw2Pgs7dEk415nQKUogpHm0LWCq6TaqOCb6z/W+Za/tcdQnCm9
	MGO4Ks3WhCObeAyKnBpi0X1kd5Z0owMBEdgUSEKpCy6gPl0XP6B06WeXaIDNesfd42/h0G2T0RE
	LeS9NNzGWnlEIISX6zVWV7i6H4OH4w4xibBbm4MNoetEwUHuabABdE1MqO+PEM3VKmSL7gN02Cg
	==
X-Received: by 2002:a05:620a:4626:b0:949:7dcb:c7af with SMTP id af79cd13be357-94d80c02a21mr90739285a.64.1797383689854;
        Tue, 15 Dec 2026 17:14:49 -0800 (PST)
Received: from localhost ([199.170.132.196])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357fa7fcsm7350456d6.16.2026.12.15.17.14.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:14:49 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH bpf-next v2 06/10] libbpf: Add ring_buffer__wait()
From: Tamir Duberstein <tamird@kernel.org>
To: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: bpf@vger.kernel.org, Andrii Nakryiko <andrii@kernel.org>, 
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, kkd@meta.com, kernel-team@meta.com, 
 Xu Kuohai <xukuohai@huaweicloud.com>
In-Reply-To: <8aebaa2582cba16c1fb2359a045c4dc659ac0412.1797349889.git.memxor@gmail.com>
References: <cover.1797349889.git.memxor@gmail.com>
 <8aebaa2582cba16c1fb2359a045c4dc659ac0412.1797349889.git.memxor@gmail.com>
Date: Tue, 15 Dec 2026 20:14:36 -0500
Message-Id: <179738367697.23203.2068570768309374041.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=445; i=tamird@kernel.org;
 h=from:subject:message-id; bh=5OkATVQP/wXTYRt80xEj/6CIoUC9LsU0A7KdLOe55Lg=;
 b=owGbwMvMwCV2wYdPVfy60HTG02pJDNmKz1iNnRTat0Qt5U99F/bqXfuMFcWyE74ucX0QKfQm/
 mvc4Q9FHRNZGMS4GCzFFFkSRQ/tTU+9vUc2891xmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 0EjHQMeYgYtTAKY60JbhN9vf/rN8T9Ze/SR4fauS8f0Hvtd/yM40zmmZuHCt1M6JAcsZGeZYFXy
 SuL6lw8R/5pkCfsXXAWGele+0F5m7bzBJ7mGt4QQA
X-Developer-Key: i=tamird@kernel.org; a=openpgp;
 fpr=5A6714204D41EC844C50273C19D6FF6092365380

On Tue, 15 Dec 2026 16:52:14 +0100, Kumar Kartikeya Dwivedi <memxor@gmail.com> wrote:
> + * @return The number of rings that have data, 0 if the timeout expired, or a
> + * negative error code on failure.

This returns the number of events reported by epoll_wait(). A ready
ring can still yield no records, e.g. if the first record is busy or
all records were discarded. Can we document that?

-- 
Tamir Duberstein <tamird@kernel.org>
