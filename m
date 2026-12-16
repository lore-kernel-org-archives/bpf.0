Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383686;
	b=MOr+9Low4+gcK2vPA6+blAwaEK/FVtUEAbHqmRKCvZknhDodUKWs8O0huE08kPWuuyXf
	 OiZVF61Wpc3lW0u5pAoszoLZTCLzzXX7q4doxwHUw6elYsRXF/Jj3czvosnJ8NbXvha9W
	 Kc5Xicy/PFX5q29AKEB2WDELFjnsNVmOoM0BWW10lMyPONzNTLr/56hPUGxhpjbpFF69N
	 dMSEiXc0EP8UwkjUuqOdLzrycWAGiZMRxrhyKKFLWbhnua+lmBX74GukJe9yJE3lx/S+x
	 imlCIkSOkjJ7srFYjp6TKuTA6DaPZSQZsq5rIJ6yAFNhO4woT5KLY0wwu+xHSMBlc/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383686;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=UVYs/+V0kMDbRDaArSfhIe/sBR9NE9qx3ZdXUxCN4Qs=;
	b=Tr/pRZe8u25hQwO8fA8mMrVe76L/silKoqIfipQvWodhM4c3KcBbmHJwJQTxOAqDJFWP
	 SXKgDX5qk7AdIUVHSn8kvAIV24Jr+sk8IbKotnsFZtr4Uqeo+FLywzGyPw3E7abwdyIHr
	 RO6xd8wE/tJRO3Tj5heQ2tH2zB+lEiGTxGw4nMdHigJ1yWhBuk5gGBv66PpsHi329XZDa
	 rqrLwMgTsVBj7dE3SuwjVXB5TeMqAbUAxrvKfyPrsKaT6qMdYLoL3Qn+fYy8Jj6GuOfcD
	 qHe6OecpEeIEdBixVWf392IG6x5PVUZJU6Lnikb816lKLEQVXvrLY3ezwytNHjf58Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F1F3606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 01:14:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F1F3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-56026665960so17285361cf.2
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 17:14:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383685; x=1797988485;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UVYs/+V0kMDbRDaArSfhIe/sBR9NE9qx3ZdXUxCN4Qs=;
        b=WEVZA4R5yxlPXJ/WX4pGybN+A1nFBWfocdWV44p5EY8SFFUTx5E95u4+Y8WMdVCgvE
         fJRCvXIMhXg56LzW7L+n9PAO4mAa4yotA2PldWH5c1Q8aIlWcnG6pxnOuxw4hEtlijmC
         lDTo9yeu5rejg25j2xOwToF2+yNocds1xXI5L+ykigitAj6rU3wrTKInpILZ/c491zgx
         5jJ+Q8EBlfS+xFbfgEdksZ6r+0Azh69RNDFSwkguP71T11QzEmQAuimuYcVB0f7xnpbN
         zxfEUEciCLAUwddfdFp1XkhehYw47PHP2i0PFlFiotDdR+lq7KyaDYrsJNwqEdITgwU+
         Wsww==
X-Gm-Message-State: AB4q+uHFYVlDdVBKHpzdaSEpBYa6yLDuN9Y5mP4uAE+HK3i1W1EmzV2O
	ZhuTj4lGQgq4sdPYClW9NO0MytmEhqOLg//dhaxRpKGgh2OSGhGNmX43
X-Gm-Gg: AZFdTZcQLbyQcxygMK9ASSLTiM4wPbf1M5toopD2d5/lBnrvCl7fZBX6YdhZ8OJNL+a
	W7E5vfDBzzEPkF6Ot3kxHf+Dao/Rab00619BRJV7HSnK2Yoj2uld/VSP5FDjJddHB/ffZBV8qF7
	rs4IaYPn/cMcd0+9HveIqTQCCheK15XtLyoHBVHr1QQ4WqmWzcu0F7YZQEaT71FoOAVRvj1wEj0
	7nFeLZQHrL8YIeva0lvdvN2D5DwknNIHVMWFijhvY2Ok2fMRJ7FEBnh//tcerUyKsG8GuaDKs9Y
	AawitR6KwZJC7AgA9LVI7Cv/TEmjmuhrRQH+Zg2VeNUDGw9f4DE3UwqThpSxnHl/eYVOagAizvL
	2qHCBuz2jRswhfO4mw9AbZImBlpw+fC7YmkbpaaA3ZUgQJaITp+YQnXtNGTHF9AbnyZTJMSMh24
	QSFMOHgJEcG7hBeIcrdX5U06L0ZamZVTGRl0NKcXcvuFZX552rawzpS5+RoFzmkuK7gkCMPbzaB
	UV//V2jOXk3SPnRkwVtQjeyOYLCAhrNCsgDS4TzUz69O7f++3+v2XRnCbD46sJUHkV3mniH0CMs
	ogOu8FPJTjna0o2bmAtLYE0+EyO+9JbJpGjioV5Qk2Fqe1UrhZEoEOkQaSZ24XyPcrHBt3UZqEx
	oWtoV0PWcXMnaQnm81pYu0FKaCBrS+eG9ETYl37KoOtFIsWnflCyAd6+33wSXCEiSqq2QMbfsUm
	V1aS4JhjWRWYVt5m3rX9g=
X-Received: by 2002:a05:622a:8450:20b0:560:20a9:723f with SMTP id d75a77b69052e-5603ff9831emr5437591cf.73.1797383685317;
        Tue, 15 Dec 2026 17:14:45 -0800 (PST)
Received: from localhost ([199.170.132.196])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e09d058sm7727061cf.12.2026.12.15.17.14.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:14:44 -0800 (PST)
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
Subject: Re: [PATCH bpf-next v2 05/10] libbpf: Add a record API for
 consuming BPF ring buffers
From: Tamir Duberstein <tamird@kernel.org>
To: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: bpf@vger.kernel.org, Alexei Starovoitov <ast@kernel.org>, 
 Andrii Nakryiko <andrii@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, kkd@meta.com, kernel-team@meta.com, 
 Xu Kuohai <xukuohai@huaweicloud.com>
In-Reply-To: <716d3d570aaba7f18e1f3c4310cbaa8b73bf6b0e.1797349889.git.memxor@gmail.com>
References: <cover.1797349889.git.memxor@gmail.com>
 <716d3d570aaba7f18e1f3c4310cbaa8b73bf6b0e.1797349889.git.memxor@gmail.com>
Date: Tue, 15 Dec 2026 20:14:36 -0500
Message-Id: <179738367697.23203.1640421223779271971.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=665; i=tamird@kernel.org;
 h=from:subject:message-id; bh=Fp88FEZYeTJYwviOqpJ5d47txwPFZngMlfYFpVNDc1g=;
 b=owGbwMvMwCV2wYdPVfy60HTG02pJDNmKT/9m6IS9bXoSxfV3bvbsSZM2HQnatVDcRkq5sfZ1+
 evZHJPudkxkYRDjYrAUU2RJFD20Nz319h7ZzHfHYeawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyMdAx1jBi5OAZhq/yaG/xE3Np7L9ZZcyiATrL/1ZPk8lrsPTHbp+BdELQsLTrzEf5nhN3va5xs
 yhVt2GvVF8NRWTHmctPmk1/czy+Pc2SzCaty8eQE=
X-Developer-Key: i=tamird@kernel.org; a=openpgp;
 fpr=5A6714204D41EC844C50273C19D6FF6092365380

On Tue, 15 Dec 2026 16:52:13 +0100, Kumar Kartikeya Dwivedi <memxor@gmail.com> wrote:
> +	 * bpf_ringbuf_commit() clears the busy bit of a record and then checks
> +	 * consumer_pos to see if it has to wake us up. We update consumer_pos
> +	 * and then check the record, so without a full barrier in between both
> +	 * sides can miss each other's update.
> +	 */
> +	smp_mb();

The tools smp_mb() falls back to a compiler barrier on LoongArch.
The same problem applies to smp_rmb() in patch 7.

I'm addressing this for the existing ringbuf implementation using
compiler atomics. Can we use those here too?

-- 
Tamir Duberstein <tamird@kernel.org>
