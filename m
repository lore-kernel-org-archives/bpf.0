Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350044;
	b=TZ3/h/G9NFP5O+qsYUsw5nmWXV3VHmjLUPF7srBFZbmphn/aYuYg8Zsu2HMmCfjjpugl
	 y2CxRiC+OgLZdOi9PBW6ZuzI8DALJ/4lWLvElSc1JKHSaywWEPQFAYlV+iE6HVB6ulZTd
	 Wfv+hWqO5ob+D1Bl1TGybN7y4fo5mAF4svTIX2GMf+xL9M9nfGpm4GDesPYsrN86lxHh/
	 gDyEhhUW4DE+SGJ8ZK2l5WfU0UtuSEcr0ChL8fZ7sEUPNNIdNw9caaa67JJ4cS8qlUB+M
	 gwTHpZKNIRJRUQbmX1ETSxks8U77lZwEV/XFfv+FxDqk0q12vraaSh+/lIBsmG5FT4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=177ZqiaHawSKxHmQmIlU71zYalzJLTOqZWa6yd7rXoA=;
	b=UglsrWNM2LL1YAd+yzp9tQ/e8VqZf504FXvDBLNyhn+4KA23tf2v4ufb7FFLUO0Qgo+9
	 EXn3h/VWEzJyQOjGjJ3PrBCngsTISK9wsXqsE+utj43b7IYkngapV12AduEZezekTO3VD
	 6MbKDubZDtJN6SWZF7Adt7BNnAhxLVqtWoVrsJOrUi8bo8qZLTkPQogp2cki8xpf/tPmo
	 fxb0fStOnwqasW/M0elK512A9eCkGmsccgu3cedVMbJLyMOq181YVF8XnCAQxbGaxnJ94
	 /ASztKYswEmV1kGIuBKv9CXBLwD0qi2GImehUdEcUWMUuoypgLOnXGvTcDiotMkOsAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sentinelone.com;
	spf=pass smtp.mailfrom=sentinelone.com;
	dkim=pass header.d=sentinelone.com header.i=@sentinelone.com header.a=rsa-sha256 header.s=google header.b=TOk7AbC7;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6E53606A31F
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 15:54:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6E53606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sentinelone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sentinelone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sentinelone.com header.i=@sentinelone.com header.a=rsa-sha256 header.s=google header.b=TOk7AbC7
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a7a3b29c11so910965e9.0
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 07:54:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sentinelone.com; s=google; t=1797350042; x=1797954842; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=177ZqiaHawSKxHmQmIlU71zYalzJLTOqZWa6yd7rXoA=;
        b=TOk7AbC7SfUPVwEiKkSHSXqHiN+UKxKzcM/4jVP+O43bOfYSjCSEUW6y9wa+57nRU9
         Hr+li+tgIq/jDoImNwA7ov2wfgiszC8pir1i8lRa02JKSJKlFQRCvjttr/wriP5xPUM/
         zPiHENFLX8WEQwAp8wEITQ14DOQcL3zqappmGU9s2MXqmP1g1K5SibfOtTacJurj236G
         zbx3qMMDcWoEfFhTBDo288iEQRFrvZJnZqLfMZlC7dSJN0/xAXGfgy10qWkhLqGfpm4S
         uU7j7DWO5y575YUIcv3Rb2fXwDbbfe3Wxi4SvVNgUEzsMYE3MCMbgRYBVlVxFFYqZSJ6
         8zHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797350042; x=1797954842;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=177ZqiaHawSKxHmQmIlU71zYalzJLTOqZWa6yd7rXoA=;
        b=z6tyJm0kSqPPCc3rs7p/le2lMY1XE+UurSqe/+i8fuYBtzZ12JAyNJuRkcVhSigHXI
         gpQawiOG7giKaWU787ozYtorRwkvK844De6YHQWqBrLcyuEGH1icW/ItrElTh4uVXbLM
         JaYGCbzSxfsUsVY8m7nYF97/5KCMIfz/B/tVb8HKQ9w/8b87C1CDAndkyDq9gDDpp0NF
         nFJICK/ZUZNnwr/DPrRkF612Ye/o+1gLjFyNEWxcUolVXrGGJxmPQivyUVysgPbVqdV4
         a8KIFFwiWhiUG+PmcIlHvpmZFEsyPNafm3jV7jjdhcKOG/6sKkTnxWxx+9vEryGvAb6i
         h6iw==
X-Forwarded-Encrypted: i=1; AL+hErHtk2HaxWMUEVDHrotvqG/QfmZUJ/ctDti4P9H9mviSQ+ZkSb7vggTbVaBJLoWkxpG7e2Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbAUzeETQK/x7Rr4oygV6svqk0SXOBPYzP1ssZ7Q6u17N15Ixa
	8feMUPW1ioejWwAQzR+9PRgeI+QeJxgc/Ge+om8QClsE/a//0G7xzWQx3cKxzKT5FHs=
X-Gm-Gg: AZFdTZf7hwoMSy9ohdhjx3u6wf3O7aJtMAcq+uaKZ3hSCE24sOKDEFp1tgXlbia6M5S
	DPeJYaliW2BJbLtCXFkFBLI2eHBwsgwsqIrnB7YHn4bt9bY7rfqCyt6OdFW4NsgbVOn9TM4usVD
	JI6HlaCefW+6EMyxsPBihcMQCuP2gKvc9HJeYTjUU6TpSsUysu0ZgvMYRigpmmxo6YLUHqnTbJH
	hJuBXOBVlIuRaGR3AFqLTPwTE5mLT3NULAtNLSId4pB3PCWNGuvELK+ARYZbd3UVSAOrsY2fe46
	Comipff1LUzGX8RVOgWgqXS+LyxXcUOFSXqqx/NFEstT1i71Ajkq2fxajKWq6QkJQdxW508EXd4
	TlSqBEJmp/YSDnrkje+T5GBrt+lXQdsviV1NoNZY21opaqhDcwNrpgy7MYWB7Eq0hkfloBhFPUe
	DgfuVmGVNS7hPUAt1wYpbyi/UvYfD+Vf6AZb2hmfinJg/zy7kcduI8b7QEAbl523mPwqn4aqB/9
	+pwwkFZ2Lo22Xgm7rdrbbRn1X3OTnzPp8xy/o2LwOFolXZM6Z8ztdc/WjRRVzBjZKecIGn5LHQN
	cpDO+4FZKdGunpqNxcVxy4kdBfxGlw4lfEGQUoMtQvOPLtiAddXuXcDPotaNAcY9Ifo=
X-Received: by 2002:a05:600c:3f14:b0:4bc:3acc:123e with SMTP id 5b1f17b1804b1-4bc3acc12c4mr169829885e9.2.1797350042330;
        Tue, 15 Dec 2026 07:54:02 -0800 (PST)
Received: from mikeba-Virtual-Machine.. ([87.58.82.119])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b17sm4829246f8f.10.2026.12.15.07.54.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:54:01 -0800 (PST)
From: Mike Bazov <mikeba@sentinelone.com>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Andrea Righi <arighi@nvidia.com>,
	Stjepan Poljak <stjepan.poljak@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Stefano Garzarella <sgarzare@redhat.com>,
	bpf@vger.kernel.org,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev
Subject: Re: [RFC PATCH 0/2] vsock: Let the host load BPF programs into the guest
Date: Tue, 15 Dec 2026 17:53:14 +0200
Message-ID: <20261215155318.112500-1-mikeba@sentinelone.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <DNHN2Z755OUN.2QULFUXG20N3C@gmail.com>
References: <20261210185254.555018-1-stjepan.poljak@gmail.com> <20261210213738.GC401640@shajnocz.csb> <DNHN2Z755OUN.2QULFUXG20N3C@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit

On Fri, Dec 11, 2026, Alexei Starovoitov wrote:
> No need for map_get_pages either.
> Andrea is working on sharing arena pages between host and guest:
> https://lore.kernel.org/bpf/20261205100518.687948-1-arighi@nvidia.com/
> With that the prog can write events into pages that the VMM maps.
> The agent only loads the prog. It doesn't have to copy events.

Hi Alexei, Andrea,

I have a similar use case with Kata Containers, where we can rely
on a cooperating guest userspace agent for the BPF control plane,
so there's no need for a kernel-side loader.

Andrea's work looks promising. However, using arenas directly would
require reimplementing much of what BPF ringbuf already provides,
including variable-sized records, concurrent producers, reservation,
submission and discard semantics.

Would you be open to supporting externally backed BPF ring buffers,
following a similar memory ownership model to Andrea's work, rather
than exporting pages from existing maps?

The goal is to preserve the existing bpf_ringbuf_* helpers while
allowing host userspace to consume events directly, without involving
guest userspace in the data path.

I'd be happy to work on this if there's interest.

Thanks,
Mike
