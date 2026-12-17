Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519557;
	b=t0Cy6MyRnXkvfE0jAjj3oWnF02qbAXEaRA1jv/e+Z3AxW/cqjSJoZ/kV4WIjYE2fDMLI
	 xr7RQ3FiGcwufar4KLDWoT/OItPzMGqgidYDYmI3xQjcLuL2zzJsPlvNDeRZG2aok9Jd0
	 x9fXfS11Mumyw6u8K+M56ZJv5Gg2tpMQxTyTg2PuYvllsD7fwhfi0wF8trINXHCEVw3sX
	 u2gBxjrs5JbgELdmrT4mmdwsI3iM8+RjRne9pSkLVPvTuiKpY0IYqkX83V0twPdUMd+61
	 GwYIyYo7EFvyeo54Yq9iqAv1gKxLLQpp1/7MSmuxiupfBkXhhU2yRloiJnxdJROowSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=uxAxASt/86afaUajtwnv5LpsQDVT3uzhwBRFBoVNoXo=;
	b=jnv/7DMA2gtojoUHbbFqer+ROjsZWbbQxUdGL+JTpBtqN/DRyRmFG6jShraV87+4Wz0f
	 LsAbqRj4FcHCpN/1rv/kKKKb/yYTtMXXKzVhGJNIMusCxnBSE2K+ANQ2pvyjvqQrOMYxj
	 1kBPMfHHnUeZK7CEgjp1udgxqdI9hibdPlRxlq3wwVpSHZNI9p6r8YH+pr1GdRE6RYabr
	 eQe7eb/FLz8C9vEKDvRjZHgx0H/6YHAwlE05oRph72UM2bh0Lq/ctLFPpysVr7JGxyy2o
	 4v666rWXzqe/mUJgy25CauYDn/uNV3TpY+jmgdrwElJ87CGCsSyw1NXkILJmworE1Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=VJbH+dvL;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26A9F606A332
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 14:59:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26A9F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=VJbH+dvL
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so522618f8f.1
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 06:59:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797519555; x=1798124355; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uxAxASt/86afaUajtwnv5LpsQDVT3uzhwBRFBoVNoXo=;
        b=VJbH+dvLV7dLTnoV6aU3+Dloi5NjDyzFevDISMC+GHOcfR5iVa1jOBGqXTa/paJfB5
         iNlLykTGQXH9Ug8QvFSeG0zTW9M7Xx9GHfuc10bdXJ5p4ZMA9j1qV2mphPDNSXvrxFPf
         Cm3DjbHk2ZVOXoDwQBBut0N0p+J/97J4j73W2DGjE2vhHP2TYIMHCm33UMiyPrmcaK8G
         71PEN4pcCPmmzz+6TPqi+6jtg82PvFhH5DZ5ysQZLZgoepxd0vy4J9Nbss+Bnd+srE02
         j4P+kT/vJGl5jThCS2/CQOldZ0eCMRGNFY+S7sdO4xsmefHHMDpXYNVeGAWRu37cGAEi
         GUEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797519555; x=1798124355;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uxAxASt/86afaUajtwnv5LpsQDVT3uzhwBRFBoVNoXo=;
        b=VrwRnb399Hl9qsXVmVJ79pqDHySGP456MhrFQxprAIONHKYff1jaahF9Vt/92Vfr6N
         yNF60zynsEyoPQA8A015kPBpxk2O+KVMKR6r+zE8lY+ARvOPtd262zZxZrX+cyT17X4q
         gDoAHRvPn/O+1+mGIDCAOr/+bT8y6/WfXE3HEg7YzG0r5fAS3NI7Y+a/V6b9uCNq4n5j
         Jq9GR248fxyB9Zz3D31nRcyDF+govyb1VWdNSwbpkTa/RWF87qjFUMLZ2zt7X6oPc9D9
         AK2MYU/ZWW85GYC21uvPYCejXb9bmxiyKtQGUcqkRysFAKW1P1aHdOIR42sO81ZU6Q+D
         Dh/Q==
X-Forwarded-Encrypted: i=1; AL+hErGVrslPaLazosecb8DvHAve+8pJ/5eFz+El0fNibI2vtEEaBl7PPr1/W7IbIMHfSBOvQ7I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMxv37QoFE4Owh4x0io1fb8sqcmEQXratZjbupemyggAxqCvEi
	ic4MGT5hd8XYX0apQvWulzwfwIbtHf/VaN8GcZnLKMPc15+7+TRFF9ilSJPsDTWnnmA=
X-Gm-Gg: AZFdTZesLa/fh89rLpftABWI8pRh9acnjCFSjKRhl28kU37wu2923DR3Wg8kSIReEPe
	iopxFBM6OBQ9msEsdZ7CRE1eQyWlLfCk3d+w2kvDCFBy4TTNtzjHUAniW7NhmQ4koQ+r/OIVr1V
	LtTH6yOn/RlwL5AOazhjruFTScXgYBtLS9Of7ctYqmckNBWuG2ZOwgWqLr6x4Ni6EiIr+96MYyg
	Zv/yz+sHUExNuZ+IGYEat4IFq5nhuKB3qDGe/B204Tc9exC1Kgidvw9UXU1Th6RvzQhFrG7vW77
	j21ZXgoNtR2BUVUWud8WGkWf48TFmxvqMBUim9/JzcHkjB+uPt9AByeirKnB9wP7gqayr8JVuJY
	dfFlIsH3c9ltQW+jvdiomtkE4L3A0C8Q3fahiH2JrJJk1Z2OAQQKnavCwh10OnHx/WfS/FQ+xPO
	lafbnF96hyDVZY0tQEtn2Am3y4OEA7SwGVOj8UYA7JM04O5hahPpK/ADmuNGfuBUScDtAZMtjPC
	NwQ3cosRM6aGLNcdrxzPp7hzMMaOxvrNSZzOuEuOIDgs8aCEq0km2N8HVTjYbAoIHG30sPsg18p
	CGWbm6IuKW9f/YDNPNLqc2ZbLbc0IL3f4GYNERDTnmdb6fG0tWF+XSDFjPPqmGAYsx0Ue3mevLO
	1Chxv
X-Received: by 2002:a05:6000:1ac5:b0:4e4:b28e:f16e with SMTP id ffacd0b85a97d-4ec1d6a63cfmr4185227f8f.43.1797519555612;
        Thu, 17 Dec 2026 06:59:15 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e616sm14898012f8f.14.2026.12.17.06.59.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 06:59:15 -0800 (PST)
Message-ID: <32021572-b4bb-4995-aed1-14f2cec7386f@blackwall.org>
Date: Thu, 17 Dec 2026 16:59:13 +0200
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH bpf-next v3 05/12] net: support XDP multi links
Content-Language: en-US, bg
To: bot+bpf-ci@kernel.org, bpf@vger.kernel.org
Cc: ast@kernel.org, daniel@iogearbox.net, kuba@kernel.org, hawk@kernel.org,
 sdf@fomichev.me, memxor@gmail.com, mykolal@meta.com, willemb@google.com,
 pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org,
 andrii@kernel.org, martin.lau@kernel.org, eddyz87@gmail.com,
 yonghong.song@linux.dev, mason@kernel.org, ihor.solodrai@linux.dev
References: <20261217134102.1002987-6-razor@blackwall.org>
 <9552ebe7dfb03f4cecc93061e46d058dc2f5b7847dd627a5c90bd7e79d5a3b06@mail.kernel.org>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <9552ebe7dfb03f4cecc93061e46d058dc2f5b7847dd627a5c90bd7e79d5a3b06@mail.kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 17/12/2026 16:32, bot+bpf-ci@kernel.org wrote:
>> net: support XDP multi links
> 
> TL;DR: In generic (SKB) mode the XDP multi-link wrapper is always marked
> single-buffer, so attaching may fail with -EBUSY on tcp-data-split devices,
> and header split may be refused, even with frags-capable programs. Behaviour
> question.
> 

By design and documented. Generic members may differ in fragment
support so the wrapper is single buffer and packets are linearized
for all of them. That rules out tcp header-data split while a generic
chain is attached, as xdp-multi.rst (patch 12) states. The legacy
program regains fragment support when it is reinstalled.
