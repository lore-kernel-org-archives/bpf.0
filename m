Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300090;
	b=Ol5YgJ+iupIlZHo/NGjryHEUBAgirCDnBqjttpdq+e+RxaF4jIbwMgiaFFzybI4eY6al
	 uCO3WwQ8fzEe6j7obPn83EfaOboYB0bTj/yLNLJ1ozXcrqN41QYr3zx8Y48hiSk/9JJBD
	 ecJZFCHdnX7HkSnTpNdxRTU91bZaaVGzmfcjpiZ9/utumPVafLvj1Kbyx8QTeMCc1uWCl
	 3EKhPbPTh0vCR9VcriXsWWx/3o1Zg5oO1vwTTMfmpJuzZYdRFSONQYkzTEIgZRKU0HHnk
	 q886aqNzqXq63i1sArFenxSa9BGVhdxmEset4Q6JvO//Rb+mig49mE0CEiUWhCBeO7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300090;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=SKJQ25KgDLBcAyryyEWKt4HPXvdRs4rPO2oql4xB6pU=;
	b=aReVapAzx1Q1E2EBDTW5BwrkufbwUo59TRymt+rOY5FfdV9h6Rnlvmc4VYvI7+QtfJf7
	 AYQTb5vMr8YsnhEViSsaarB+LG63jtOtpU0o/qmSiJgSnRuTL8rG4iACHb3YekwOhVjgb
	 io8lQo//wENstWocEnFVKz/emhN4nLlqZb3l/Q/TJWsCkI3V/X50dNz95sip1n2KcMNGo
	 fUxiBKxZJkw83FxxV/Mm4sR8LlJFF4AHu4gnowMduDdvu1tlmPvabQNO2NYvGT1GTyJrv
	 AzvodKi4LstOpmCXTyldNvsiF7UODTqNwwWR+epSeywdp+3uTpWMn400RdEI5SYIx8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oGSG9w7D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70EDB606AC3C;
	Thu,  3 Dec 2026 12:14:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oGSG9w7D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C867C1F00899;
	Thu,  3 Dec 2026 12:14:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796300090;
	bh=SKJQ25KgDLBcAyryyEWKt4HPXvdRs4rPO2oql4xB6pU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oGSG9w7D+iHWFb62p4+tsbB7+//alskas6yMUxYhO9yNwB1518jN0Ip80rstTs01L
	 YppfoHT4s8dNT9aJ4jzw2Ilyc6Z60mXHTnhs8KxzaIfJc9C8qY0c9f1IuojkA/r8Rm
	 9IfXrmXposY6Xc1CWVCoQkqxeWQfnhmyxVwS1Sb0/TExXe40BQxpt8Uqn799+c//C/
	 mGEYliORk1wWLkDCDtjKIuuPfAabkScJK8mA9ErAryXiwidhgQYnFek6V08l5l38Zl
	 rEfVFCe2uh2JuY+0duQKjwIkXQ5nb2tf6CuIVyn1n8wNpDfzr0c5At290bWvMwQ+i1
	 O+ezW6p9n3vFg==
Date: Thu, 3 Dec 2026 14:14:45 +0200
From: Leon Romanovsky <leon@kernel.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Eric Curtin <eric.curtin@docker.com>,
	Eric Curtin <ericcurtin17@gmail.com>, linux-kernel@vger.kernel.org,
	Ryan Roberts <ryan.roberts@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	=?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>,
	=?iso-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Muchun Song <muchun.song@linux.dev>,
	Mike Rapoport <rppt@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Sabrina Dubroca <sd@queasysnail.net>,
	Christian Brauner <brauner@kernel.org>, Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>,
	Richard Cochran <richardcochran@gmail.com>,
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Yixun Lan <dlan@kernel.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	Russell King <linux@armlinux.org.uk>,
	Samuel Holland <samuel.holland@sifive.com>,
	Chen Wang <chen.wang@linux.dev>,
	Inochi Amaoto <inochiama@gmail.com>,
	Gary Yang <gary.yang@cixtech.com>,
	Fugang Duan <fugang.duan@cixtech.com>,
	CIX Linux Kernel Upstream Group <cix-kernel-upstream@cixtech.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	Heiko Stuebner <heiko@sntech.de>, Guo Ren <guoren@kernel.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	linux-security-module@vger.kernel.org, netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org, linux-mm@kvack.org,
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev,
	rust-for-linux@vger.kernel.org, sophgo@lists.linux.dev,
	x86@kernel.org, linux-coco@lists.linux.dev, kvm@vger.kernel.org,
	bpf@vger.kernel.org, linux-mediatek@lists.infradead.org,
	linux-renesas-soc@vger.kernel.org,
	linux-rockchip@lists.infradead.org, linux-csky@vger.kernel.org,
	llvm@lists.linux.dev, linux-media@vger.kernel.org,
	dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org
Subject: Re: [RFC PATCH v2 0/5] RDMA: Prepare for boot-time page size
 selection on arm64
Message-ID: <20261203121445.GQ31440@unreal>
References: <20261202032044.1705331-1-ericcurtin17@gmail.com>
 <aw_jWZ_swp33wzh7@gremlin>
 <CAPGL-ufCmU_qk=NQqU9irGg1oLvLbexCKcQt5ME1cXihxKCEhQ@mail.gmail.com>
 <axAo7QTXweUmrJry@gremlin>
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
Content-Disposition: inline
In-Reply-To: <axAo7QTXweUmrJry@gremlin>

On Wed, Dec 02, 2026 at 02:20:20PM +0000, Lorenzo Stoakes (ARM) wrote:
> Nacked-by: Lorenzo Stoakes <ljs@kernel.org>

I didn't expect anything else after that "<... 12 MiB of text ...>" line.

Thanks

> 
> --
> Cheers, Lorenzo
> 
