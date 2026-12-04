Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.42.244.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409245;
	b=mO1hQL1vakS/nuNLU2gDQZAUPHMVR/i1digschBj8sRxuC7CrRBYvN+1UEFb4O/FoG6e
	 cZ8U2GVeJ5VlOK3MVEyvV216cI4qrXBBiIx1LTiW03GFTZOA30lsqF3U3cUOyqs7y9zvi
	 NYgiV9I6trQ8GuZT9oLCv/oy/yoQpb5pyu2Ue5ZQevDGwCCTyhjDl2aT2c2OwEhMnzaEQ
	 IG8++x8e1zYYPDDKItOQCnPUhZRYBXk8FACDUDSsiqx/X4EoNlLE/WbF12D2dG3SVzc0K
	 fgxVz4Pk2Nh0P2n+IL4UPkHEafncWflNDPBYH2pYgECEAspAj2ZqV1cHmphrVvwcelQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409245;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization:x-ms-reactions:X-purgate-ID:X-purgate-type:
	 X-purgate-size:X-Notice:X-purgate:X-purgate:X-pfmilter;
	bh=/DbGN4ZE6dYmogKdehOND38L5jWNSYPZdC3lUMbqEJs=;
	b=YdkmOCXV2x3fbnyHkdMAIrR0jh+nQuSzdIgNyJvjZ4yWLlC/sGad3rmPmwheFflcwBqz
	 C797MPbWXS0vNU39uJfYWy8Vu4APwye316v7Ocmn9J/BuZ/PPgZo16VB2MA2R4g+uss9b
	 iloE5+dwZF+LbvDixFDBgOEeCW976yaArHAIqqeNkKGRBhqqFNusJzLAACrQc2ADJVa2f
	 cm37sFqi8QmQUs29hgMiK9J+Nw6WKyWgrZcEyB+s9daplf4oGWUKinZG57FY2R50Oxvi+
	 F655iMZW/ObYZoed5JpZmCkScl7V2f8w3oH3Lzb8JGQzkoNeNr7m6du8NMauir5uVSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fritz.com;
	spf=pass smtp.mailfrom=fritz.com;
	dkim=pass header.d=fritz.com header.i=@fritz.com header.a=rsa-sha256 header.s=mail header.b=H4kq5HmE;
	arc=none smtp.remote-ip=212.42.244.119
Received: from mail.avm.de (mail.avm.de [212.42.244.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 756AB606A322;
	Fri,  4 Dec 2026 18:34:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 756AB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fritz.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fritz.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fritz.com header.i=@fritz.com header.a=rsa-sha256 header.s=mail header.b=H4kq5HmE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=fritz.com; s=mail;
	t=1796409233; bh=CfyRPqWj38kQ/EssyJAL+yzXtQ3jvvjKbLwh9R+6wBU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=H4kq5HmEFH0ufKuZQjGtMryUE0emla/O7/0dv1as+0QrACeALxtfznksLlhGBeGlM
	 KNlles0rJ92OturSWvjd/jNXEzYujn2voyw4lQO9IWPSRsRMgrGcIkPzZ28aSkPJn1
	 X/uqOeGf2buEcLRInb/hsxUP58c7r47fI8sdHbOoW5/Q98PPliAx1cn/ddSQAjjOfQ
	 ugSDeANSMl6VDtpSuaZYLX9Sl75uWclS1hwcDRKWqiH3mJj7DcpF1MmCR0FBwRm9tX
	 qbe47p2hM4wXwoTKGqLVDVLnb7NPQbOCUPw2XV1vdWCl6ZloWADXcMO0IhKjGVgUJi
	 V9LM6uf8CQluA==
Received: from [212.42.244.78] (helo=mail.avm.de)
	by mail.avm.de with ESMTP (eXpurgate 4.57.1)
	(envelope-from <n.schier@fritz.com>)
	id 6b130791-9684-7f0000032729-7f000001d242-1
	for <multiple-recipients>; Fri, 04 Dec 2026 19:33:53 +0100
Received: from mail-auth.fritz.com (unknown [212.42.244.78])
	by mail.avm.de (Postfix) with ESMTPS;
	Fri,  4 Dec 2026 19:33:53 +0100 (CET)
Date: Fri, 4 Dec 2026 19:33:52 +0100
From: Nicolas Schier <n.schier@fritz.com>
To: Sasha Levin <sashal@kernel.org>
Cc: Nathan Chancellor <nathan@kernel.org>, Shuah Khan <shuah@kernel.org>,
	Dan Rue <dan.rue@linaro.org>,
	=?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>,
	linux-kbuild@vger.kernel.org, linux-kselftest@vger.kernel.org,
	bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] kbuild: sort the config fragments in kselftest-merge
Message-ID: <20261204-steadfast-flawless-grouse-a14e6a@l-nschier-aarch64>
References: <20261203184837.390792-1-sashal@kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261203184837.390792-1-sashal@kernel.org>
Organization: FRITZ! Technology GmbH
x-ms-reactions: disallow
X-purgate-ID: 149429::1796409233-CE5ABB72-4C7D01BD/0/0
X-purgate-type: clean
X-purgate-size: 1406
X-Notice: Whitelisted
X-purgate: This mail is considered clean (visit https://www.eleven.de for further information)
X-purgate: clean
X-pfmilter: host: postfix-mx-02  mail-id: B070BA0526  external: no

On Thu, Dec 03, 2026 at 01:48:37PM -0500, Sasha Levin wrote:
> kselftest-merge passes the selftest config fragments to merge_config.sh
> in the order find(1) returns them, which is the directory order of the
> filesystem. Where two fragments select different members of a choice,
> the result depends on which of them is merged last, so the same tree can
> give different configurations on different machines.
>=20
> Two choices are affected today:
>=20
>  - bpf/config.aarch64 and bpf/config.s390x select HZ_100, while
>    net/packetdrill/config selects HZ_1000;
>  - bpf/config, exec/config and ftrace/config select DEBUG_INFO_DWARF4,
>    while vsock/config selects DEBUG_INFO_DWARF_TOOLCHAIN_DEFAULT.
>=20
> KernelCI builds its selftest kernels with this target. Its arm64 builds
> of v7.4-rc5-100-g0810bd27d7bb and v7.4-rc5-103-gd06ce6f1eb5e merged the
> fragments in different orders, and the two configurations differ only in
> the timer frequency: HZ is 100 in the first and 1000 in the second.
>=20
> Sort the list. The Makefile sets LC_COLLATE=3DC, so the order is the same
> everywhere. The shell glob that find replaced was sorted as well.
>=20
> Fixes: 6d3db46c8e33 ("kbuild: teach kselftest-merge to find nested config=
 files")
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---

Thanks!

Reviewed-by: Nicolas Schier <n.schier@fritz.com>

--=20
Nicolas
