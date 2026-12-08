Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725323;
	b=lgMY/O8YIvMEJv35ouaWNRzXISASQSZpZOcrl/bl6CXVJusjxeipQBbGouCyU346yVdl
	 GbpsMg7109cgjtRnhr6QfCRONidP+JhDzN7y4yZdWGDUOpO9z7/389M6mpAxKh23EXs92
	 q4byQ4BsKCVcNcOirqIE/alMjix3lwXcu140JO25A8ImGKt1aRr2qm47x4235iXEFreG/
	 c2BpQi5YgPUwOvEBsYtQa2s6CB2Rou3MFi/S0pO7CkGrpwlgfhBgC2/iI86dhqpbjrrlH
	 FmSwSKg6PRj3sxtdWSqmG0gLjf9tjqNvtRJiCxuXXikf1FyXATjScbAqA5xlW2IDqjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725323;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4XuBNg0y4+z+9vFXVkIWQbtbK9YsAgGtKUlMcg1wr0Q=;
	b=VYIsiL+dTjtSppHZesVlOs1FTkpNFKkU+OuMnkR2QQ3/T9S1p7j++HKfrqeXb20PbOqS
	 sXcaajMk8r/gB59VSlggfx5O0auOrIWAC1U2mK4ZmpGsiyVtkx8C/FEPgvPdiKEex8+Zm
	 2EDjheClOClh/uen0S1A21bJ+tulCcZeZAwYYDQVSbG3RIw3Ne6vKrn/VLjRIOyLNRwlI
	 nagD9rsyb1PYZPpzAlH3phbNT5E6KE0D/FkkXveK/rQr1/u+tjg1fwi7ioUsafhaRTVRT
	 RFvYV181PhaXl0VItkJ9cSHz+6JdMZYmA9459ozkeoWPkJXpDSHphorU9un7luvhC1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aobk7sDE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ACF6606A339
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 10:22:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aobk7sDE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CAC41F00936;
	Tue,  8 Dec 2026 10:22:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796725323;
	bh=4XuBNg0y4+z+9vFXVkIWQbtbK9YsAgGtKUlMcg1wr0Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Aobk7sDE9rgOq+E6i9PB8Loh0XIPcY3I7JjrHJgS4OtkDB38D1CSzO37uswflw0lT
	 NsPT2gurvodZazk8V3AjwS5NbWMYupg/ylhOJrlvsONZvvHHxEYrJ52Txk3YlTi1dI
	 RKjQF1yYriyHnhCy4Hw81C431hYU1EDP8m0Gt7EY9aAWqEB08nzrcL+nB+v5Psvlbx
	 ubzk56tLlymCKh7OMNvLcMWJVCn7163xF2BfjQzCKS60NgJomITaq9WD3HiHgO2PaA
	 D7FUzBVAhEoh2by+Fe7a2ORWXtplJnjd9IINe3OwbL0QiGZQyzp7v1/3CbbUO3xn/a
	 XX1IJDoOmbSyg==
Message-ID: <sashiko-outbox-256172@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2 07/10] ice: take the switch rule AQ error from
 the response descriptor
Reply-To: sashiko-reviews@lists.linux.dev
To: "Petr Oros" <poros@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, bpf@vger.kernel.org
In-Reply-To: <20261207102028.1027184-8-poros@redhat.com>
References: <20261207102028.1027184-1-poros@redhat.com>
 <20261207102028.1027184-8-poros@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 10:22:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ice: ice_aq_alloc_free_res() drops ENOSPC on shared MAC VSI
  list alloc
--

commit b351d5dc1f19a6fcbee13290c0d3a4cf0d6b2758
Author: Petr Oros <poros@redhat.com>

ice: take the switch rule AQ error from the response descriptor

This commit reads the admin queue error from desc.retval in
ice_aq_sw_rules() instead of hw->adminq.sq_last_status, translates
LIBIE_AQ_RC_ENOSPC on rule addition to -ENOSPC, and updates
ice_vsi_sync_fltr() to check err =3D=3D -ENOSPC.

> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethe=
rnet/intel/ice/ice_main.c
> index d06bd5f28509f..bbc20f362c440 100644
> --- a/drivers/net/ethernet/intel/ice/ice_main.c
> +++ b/drivers/net/ethernet/intel/ice/ice_main.c

[ ... ]

> @@ -383,7 +381,7 @@ static int ice_vsi_sync_fltr(struct ice_vsi *vsi)
>  		 * should go into promiscuous mode. There should be some
>  		 * space reserved for promiscuous filters.
>  		 */
> -		if (hw->adminq.sq_last_status =3D=3D LIBIE_AQ_RC_ENOSPC &&
> +		if (err =3D=3D -ENOSPC &&
>  		    !test_and_set_bit(ICE_FLTR_OVERFLOW_PROMISC,
>  				      vsi->state)) {
>  			promisc_forced_on =3D true;

[Severity: Medium]
Can this miss MAC filter overflow handling when a shared MAC filter
exhausts firmware VSI list replication resources?

When adding a MAC address already present on another VSI,
ice_fltr_add_mac_list() calls ice_create_vsi_list_rule() ->
ice_aq_alloc_free_vsi_list() -> ice_aq_alloc_free_res() to allocate a
VSI list.

Unlike ice_aq_sw_rules(), ice_aq_alloc_free_res() returns the raw status
from ice_aq_send_cmd() without translating LIBIE_AQ_RC_ENOSPC in
desc.retval to -ENOSPC, so it returns -EIO.

Because err is -EIO, ice_vsi_sync_fltr() skips forcing promiscuous mode,
re-arms the filter changed bits, and causes ice_sync_fltr_subtask() to
retry endlessly while repeatedly logging "Failed to add MAC filters".

Translating LIBIE_AQ_RC_ENOSPC to -ENOSPC on allocation failure in
ice_aq_alloc_free_res() would preserve the overflow path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207102028.1027=
184-1-poros@redhat.com?part=3D7
